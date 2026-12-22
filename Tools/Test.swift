import Foundation
import ImageIO

@main
struct TrainingReplay {
    @MainActor static func main() throws {
        let suite = "test.stolen.local"
        let storage = UserDefaults(suiteName: suite)!
        storage.removePersistentDomain(forName: suite)
        let root = URL(fileURLWithPath: "App/dat", isDirectory: true)
        let game = Game(resources: root, storage: storage)
        for file in try FileManager.default.contentsOfDirectory(at: root, includingPropertiesForKeys: nil)
        where file.pathExtension == "mid" {
            let player = try game.midiPlayer(Data(contentsOf: file))
            precondition(player.duration > 0)
        }

        try game.boot()
        let checking = ProcessInfo.processInfo.environment["CHECK_TRAINING"] != nil
        var events = CommandLine.arguments.dropFirst().map { event in
            event.split(separator: ":").compactMap { Int($0) }
        }[...]
        for frame in 0..<300 {
            try autoreleasepool {
                while let event = events.first, event.first == frame {
                    events.removeFirst()
                    if event.count == 3 {
                        try game.press(game.canvas, event[1], event[2])
                        try game.releaseTouch(game.canvas, event[1], event[2])
                    } else if event.count == 2 {
                        try game.keyDown(game.canvas, event[1])
                        try game.keyUp(game.canvas, event[1])
                    } else { throw Fault.format }
                }
                try game.tick(at: frame * Game.frameMilliseconds)
                if checking {
                    switch frame {
                    case 20: precondition(game.splashFrames.count == 2 && game.gameState == 2)
                    case 40: precondition(game.gameState == 2)
                    case 160: precondition(game.gameState == 3)
                    case 299:
                        precondition(game.gameState == 1 && game.running != 0)
                        try game.pause()
                        precondition(game.running == 0)
                        try game.resume()
                        try game.tick(at: game.now + Game.frameMilliseconds)
                        precondition(game.running != 0 && game.gameState == 1)
                        let balance = game.cash
                        try game.saveProgress()
                        game.cash = 123456
                        try game.loadProgress()
                        precondition(game.cash == balance)
                    default: break
                    }
                }
                if frame.isMultiple(of: 20) || frame == 299 {
                    print("Frame \(frame): state=\(game.gameState), running=\(game.running)")
                    let file = URL(fileURLWithPath: String(format: ".build/%03d.png", frame))
                    guard let output = CGImageDestinationCreateWithURL(file as CFURL, "public.png" as CFString, 1, nil)
                    else { throw Fault.resource }
                    CGImageDestinationAddImage(output, try game.snapshot(), nil)
                    guard CGImageDestinationFinalize(output) else { throw Fault.resource }
                }
            }
        }
        precondition(events.isEmpty, "Unreplayed events: use frames 0 to 299 in ascending order")
        if checking { try checkExit(resources: root) }
    }

    @MainActor private static func checkExit(resources: URL) throws {
        let suite = "test.stolen.exit"
        let storage = UserDefaults(suiteName: suite)!
        storage.removePersistentDomain(forName: suite)
        defer { storage.removePersistentDomain(forName: suite) }
        let game = Game(resources: resources, storage: storage)
        try game.boot()
        for frame in 0...70 {
            if frame == 25 || frame == 45 || frame == 70 {
                // Dismiss the opening notice, select Exit, then activate it.
                let (x, y) = frame == 25 ? (40, 610) : (240, 477)
                try game.press(game.canvas, x, y)
                try game.releaseTouch(game.canvas, x, y)
            }
            try game.tick(at: frame * Game.frameMilliseconds)
            if frame == 45 { precondition(game.running != 0 && game.quitting == 0) }
        }
        precondition(game.quitting != 0 && game.running == 0)
        try game.finish()
        precondition(game.gameState == -1 && game.running == 0)
        print("Exit: game stopped")
    }
}
