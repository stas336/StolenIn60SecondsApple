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

    func sceneDidBecomeActive(_ scene: UIScene) { controller.setPlaying(true) }
    func sceneWillResignActive(_ scene: UIScene) { controller.setPlaying(false) }
    func sceneDidDisconnect(_ scene: UIScene) { controller.setPlaying(false) }
}

final class GameController: UIViewController {
    private var game = Game(resources: Bundle.main.bundleURL.appendingPathComponent("dat"), storage: .standard)
    private var timer: Timer?
    private var failed = false
    private var hasExited = false
    private var splashTicks = 0

    override var prefersStatusBarHidden: Bool { true }
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override var canBecomeFirstResponder: Bool { true }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        // The root view covers the entire window, including the safe-area
        // margins. Scale the complete canvas, not just its central crop.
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
        failed = false
        splashTicks = 0
        do {
            try game.boot()
            render()
        } catch { interrupt(error) }
    }

    private func restart() {
        hasExited = false
        game = Game(resources: game.resources, storage: game.storage)
        boot()
        if view.window?.windowScene?.activationState == .foregroundActive { setPlaying(true) }
    }

    private func exitGame() throws {
        try game.finish()
        hasExited = true
        timer?.invalidate()
        timer = nil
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
        guard hasExited else { return }
        view.layer.contents = nil
        let alert = UIAlertController(title: "Game closed",
                                      message: "Swipe up to go Home, or play again.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Play Again", style: .default) { [weak self] _ in
            self?.restart()
        })
        present(alert, animated: true)
    }

    private func interrupt(_ error: Error) {
        guard !failed else { return }
        failed = true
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

    func setPlaying(_ active: Bool) {
        loadViewIfNeeded()
        guard !hasExited, active != (timer != nil) else { return }
        do {
            if active {
                let interval = Double(Game.frameMilliseconds) / 1000
                let timer = Timer(timeInterval: interval, repeats: true) { [weak self] _ in
                    MainActor.assumeIsolated { self?.render() }
                }
                self.timer = timer
                RunLoop.main.add(timer, forMode: .common)
                if !failed && game.running == 0 && game.quitting == 0 { try game.resume() }
            } else {
                timer?.invalidate()
                timer = nil
                if !failed && game.running != 0 { try game.pause() }
            }
        } catch { interrupt(error) }
    }

    private func advanceSplash() {
        game.splashFrames.removeFirst()
        splashTicks = 0
    }

    private func render() {
        guard !failed, !hasExited else { return }
        do {
            if game.quitting != 0 && game.running == 0 {
                try exitGame()
                return
            }
            if game.splashFrames.isEmpty { try game.tick(at: game.now + Game.frameMilliseconds) }
            if let splash = game.splashFrames.first {
                view.layer.contents = splash
                splashTicks += 1
                if splashTicks >= 2000 / Game.frameMilliseconds { advanceSplash() }
            } else {
                view.layer.contents = try game.snapshot()
            }
        } catch { interrupt(error) }
    }

    private var acceptsInput: Bool { timer != nil && !failed && game.running != 0 }

    private func handle(_ touches: Set<UITouch>, down: Bool) {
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
            if down { try game.press(game.canvas, x, y) }
            else { try game.releaseTouch(game.canvas, x, y) }
        } catch { interrupt(error) }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handle(touches, down: true)
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        handle(touches, down: false)
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        handle(touches, down: false)
    }

    private func handle(_ presses: Set<UIPress>, down: Bool) -> Bool {
        guard acceptsInput, let key = presses.first?.key else { return false }
        let code: Int
        switch key.keyCode {
        case .keyboardUpArrow: code = 50
        case .keyboardDownArrow: code = 56
        case .keyboardLeftArrow: code = 52
        case .keyboardRightArrow: code = 54
        case .keyboardReturnOrEnter, .keyboardSpacebar: code = 53
        case .keyboardEscape: code = 22
        case .keyboardTab: code = 21
        default:
            guard key.characters.count == 1, let character = key.characters.first,
                  "0123456789*#".contains(character), let ascii = character.asciiValue else { return false }
            code = Int(ascii)
        }
        do {
            if down { try game.keyDown(game.canvas, code) }
            else { try game.keyUp(game.canvas, code) }
        } catch { interrupt(error) }
        return true
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if !handle(presses, down: true) { super.pressesBegan(presses, with: event) }
    }

    override func pressesEnded(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if !handle(presses, down: false) { super.pressesEnded(presses, with: event) }
    }

    override func pressesCancelled(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        if !handle(presses, down: false) { super.pressesCancelled(presses, with: event) }
    }
}
