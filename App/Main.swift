import UIKit

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {}

@objc(SceneDelegate)
final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    private let controller = GameController()

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: scene)
        window.rootViewController = controller
        self.window = window
        window.makeKeyAndVisible()
    }

    func sceneDidBecomeActive(_ scene: UIScene) { controller.setSceneActive(true) }
    func sceneWillResignActive(_ scene: UIScene) { controller.setSceneActive(false) }
    func sceneDidDisconnect(_ scene: UIScene) { controller.setSceneActive(false) }
}

final class GameController: UIViewController {
    private enum Status {
        case ready, interrupted, closed
    }

    private var game = Game(
        resources: (Bundle.main.resourceURL ?? Bundle.main.bundleURL).appendingPathComponent("dat"),
        storage: .standard
    )
    private var timer: Timer?
    private var status = Status.ready
    private var splashTicks = 0

    override var prefersStatusBarHidden: Bool { true }
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override var canBecomeFirstResponder: Bool { true }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        // Scale the complete canvas to the root view, including the safe-area margins.
        view.layer.contentsGravity = .resize
        view.layer.magnificationFilter = .nearest
        view.layer.minificationFilter = .nearest
        boot()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        becomeFirstResponder()
    }

    private func boot() {
        status = .ready
        splashTicks = 0
        do {
            try game.boot()
            renderFrame()
        } catch { interrupt(error) }
    }

    private func restart() {
        game = Game(resources: game.resources, storage: game.storage)
        boot()
        if view.window?.windowScene?.activationState == .foregroundActive { setSceneActive(true) }
    }

    private func exitGame() throws {
        try game.finish()
        status = .closed
        stopTimer()
        guard let session = view.window?.windowScene?.session else {
            showClosedGame()
            return
        }
        UIApplication.shared.requestSceneSessionDestruction(session, options: nil) { [weak self] error in
            NSLog("Could not dismiss game window: %@", error.localizedDescription)
            self?.showClosedGame()
        }
    }

    private func showClosedGame() {
        guard status == .closed else { return }
        view.layer.contents = nil
        let alert = UIAlertController(title: "Game closed",
                                      message: "Play again to start a new session.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Play Again", style: .default) { [weak self] _ in
            self?.restart()
        })
        present(alert, animated: true)
    }

    private func interrupt(_ error: Error) {
        guard status == .ready else { return }
        status = .interrupted
        stopTimer()
        NSLog("Game interrupted: %@", String(describing: error))
        Task { @MainActor [weak self] in
            let alert = UIAlertController(title: "Game interrupted",
                                          message: "Restart from the last saved progress.",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Restart", style: .default) { [weak self] _ in
                self?.restart()
            })
            self?.present(alert, animated: true)
        }
    }

    func setSceneActive(_ active: Bool) {
        loadViewIfNeeded()
        guard status == .ready, active != (timer != nil) else { return }
        do {
            if active {
                if !game.isRunning && !game.shouldExit { try game.resume() }
                let interval = Double(Game.frameMilliseconds) / 1000
                let timer = Timer(timeInterval: interval, repeats: true) { [weak self] timer in
                    guard let self else {
                        timer.invalidate()
                        return
                    }
                    MainActor.assumeIsolated { self.renderFrame() }
                }
                self.timer = timer
                RunLoop.main.add(timer, forMode: .common)
            } else {
                stopTimer()
                if game.isRunning { try game.pause() }
            }
        } catch { interrupt(error) }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    private func advanceSplash() {
        game.advanceSplash()
        splashTicks = 0
    }

    private func renderFrame() {
        guard status == .ready else { return }
        do {
            if game.shouldExit {
                try exitGame()
                return
            }
            if let splash = game.splashFrames.first {
                view.layer.contents = splash
                splashTicks += 1
                if splashTicks >= Game.splashMilliseconds / Game.frameMilliseconds { advanceSplash() }
            } else {
                view.layer.contents = try game.advanceFrame()
            }
        } catch { interrupt(error) }
    }

    private var acceptsInput: Bool { timer != nil && game.isRunning }

    private func handleTouch(_ touches: Set<UITouch>, down: Bool) {
        guard acceptsInput, let touch = touches.first, !view.bounds.isEmpty else { return }
        if !game.splashFrames.isEmpty {
            if down { advanceSplash() }
            return
        }
        let point = touch.location(in: view)
        let bounds = view.bounds
        if down && !bounds.contains(point) { return }
        let x = Int((point.x - bounds.minX) * CGFloat(Game.width) / bounds.width)
        let y = Int((point.y - bounds.minY) * CGFloat(Game.height) / bounds.height)
        do {
            try game.touch(x: x, y: y, pressed: down)
        } catch { interrupt(error) }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches, down: true)
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches, down: false)
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches, down: false)
    }

    private func handleKeyPress(_ presses: Set<UIPress>, down: Bool) -> Bool {
        guard acceptsInput, let key = presses.first?.key, let code = gameKeyCode(for: key) else { return false }
        do {
            try game.key(code, pressed: down)
        } catch { interrupt(error) }
        return true
    }

    private func gameKeyCode(for key: UIKey) -> Int? {
        switch key.keyCode {
        case .keyboardUpArrow: 50
        case .keyboardDownArrow: 56
        case .keyboardLeftArrow: 52
        case .keyboardRightArrow: 54
        case .keyboardReturnOrEnter, .keyboardSpacebar: 53
        case .keyboardEscape: 22
        case .keyboardTab: 21
        default:
            if key.characters.count == 1, let character = key.characters.first,
               "0123456789*#".contains(character), let ascii = character.asciiValue {
                Int(ascii)
            } else {
                nil
            }
        }
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if !handleKeyPress(presses, down: true) { super.pressesBegan(presses, with: event) }
    }

    override func pressesEnded(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if !handleKeyPress(presses, down: false) { super.pressesEnded(presses, with: event) }
    }

    override func pressesCancelled(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if !handleKeyPress(presses, down: false) { super.pressesCancelled(presses, with: event) }
    }
}
