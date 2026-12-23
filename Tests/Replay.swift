import CoreGraphics
import Foundation

@main
@MainActor
struct GameReplay {
    private struct Failure: Error, CustomStringConvertible {
        let description: String
    }

    // These are fields in the translated game state.
    private static let sceneSlot = 97
    private static let difficultySlot = 108
    private static let missionSlot = 145
    private static let balanceSlot = 149

    private enum Scene: Int {
        case stopped = -1
        case planning = 1
        case menu = 2
        case office = 3
    }

    static func main() {
        let resources = URL(fileURLWithPath: "App/dat", isDirectory: true)
        do {
            try checkAudioAssets(resources, decodeMIDI: CommandLine.arguments.contains("--audio"))
            try checkTraining(resources)
            try checkSave(resources)
            try checkExit(resources)
        } catch {
            FileHandle.standardError.write(Data("FAIL: \(error)\n".utf8))
            exit(EXIT_FAILURE)
        }
    }

    private static func checkAudioAssets(_ resources: URL, decodeMIDI: Bool) throws {
        let game = Game(resources: resources, storage: .standard)
        let bank = try game.resource(named: "Pocket.sf2")
        try expect(bank.starts(with: "RIFF".utf8) && bank.dropFirst(8).starts(with: "sfbk".utf8),
                   "Pocket.sf2 must contain a SoundFont bank")

        for track in ["alarm", "fail", "menu", "plan", "rob", "succ", "tik"] {
            let filename = "\(track).mid"
            let data = try game.resource(named: filename)
            try expect(data.starts(with: "MThd".utf8), "Expected a MIDI header in \(filename)")
            if decodeMIDI {
                let player = try game.midiPlayer(data)
                try expect(player.duration > 0, "Expected \(filename) to have a positive duration")
            }
        }
        print(decodeMIDI ? "PASS: SoundFont and seven decoded MIDI tracks" : "PASS: SoundFont and seven MIDI assets")
    }

    private static func checkTraining(_ resources: URL) throws {
        try withStorage { _, storage in
            let game = Game(resources: resources, storage: storage)
            try game.boot()
            let taps: [Int: (Int, Int)] = [
                25: (40, 610), 45: (240, 165), 65: (40, 610), 85: (40, 610),
                105: (40, 610), 125: (40, 610), 145: (370, 300), 165: (370, 300),
                185: (40, 610), 205: (40, 610), 220: (132, 246), 235: (148, 370),
                250: (350, 400), 265: (350, 400), 280: (40, 610),
            ]
            try replay(game, through: 299, taps: taps) { frame, image in
                switch frame {
                case 20:
                    try expect(image.width == 480 && image.height == 640, "Expected a 480 × 640 canvas")
                    try expect(game.splashFrames.count == 2, "Expected both startup splashes")
                    game.advanceSplash()
                    try expect(game.splashFrames.count == 1, "Expected the first splash to advance")
                    game.advanceSplash()
                    try expect(game.splashFrames.isEmpty, "Expected the splash queue to be empty")
                    try expectScene(.menu, in: game, after: "startup")
                case 160:
                    try expectScene(.office, in: game, after: "entering Training")
                case 299:
                    try expectScene(.planning, in: game, after: "opening the first plan")
                default:
                    break
                }
            }
            try expect(game.isRunning, "Expected the game to be running in the planning screen")
            try game.pause()
            try expect(!game.isRunning, "Expected pause to stop the game")
            try expectScene(.stopped, in: game, after: "pausing")
            try game.resume()
            _ = try game.advanceFrame()
            try expect(game.isRunning, "Expected resume to restart the game")
            try expectScene(.planning, in: game, after: "resuming")
        }
        print("PASS: Startup, Training, and pause/resume")
    }

    private static func checkSave(_ resources: URL) throws {
        try withStorage { suite, storage in
            let game = Game(resources: resources, storage: storage)
            try game.boot()
            // Choose Unlimited difficulty, which keeps cash across mission loads.
            try replay(game, through: 100, taps: [25: (40, 610), 45: (240, 165), 65: (240, 273), 85: (40, 610)])
            try expect(game.globals[difficultySlot] == 0 && game.globals[missionSlot] == 7,
                       "Expected the first campaign mission before saving")

            // This balance exercises all four bytes of the legacy big-endian field.
            let balance = 0x01_23_AB_CD
            game.globals[balanceSlot] = balance
            try game.saveProgress()
            let records = storage.dictionary(forKey: "rms.save1")
            try expect(records?["1"] as? Data == Data([0, 7, 0x01, 0x23, 0xAB, 0xCD, 0]),
                       "The campaign save payload changed from the initial commit's format")
            try expect(records?["2"] as? Data == Data([3]) && records?["next"] as? Int == 3,
                       "The legacy save record IDs or progress metadata changed")

            guard let reopened = UserDefaults(suiteName: suite) else {
                throw Failure(description: "Cannot reopen test storage")
            }
            let restored = Game(resources: resources, storage: reopened)
            try restored.boot()
            try replay(restored, through: 20)
            restored.globals[balanceSlot] = 0
            try restored.loadProgress()
            try expect(restored.globals[balanceSlot] == balance && restored.globals[missionSlot] == 7,
                       "A fresh game failed to load the saved balance and mission")
        }
        print("PASS: Legacy campaign save format and fresh-game load")
    }

    private static func checkExit(_ resources: URL) throws {
        try withStorage { _, storage in
            let game = Game(resources: resources, storage: storage)
            try game.boot()
            try replay(game, through: 70, taps: [25: (40, 610), 45: (240, 477), 70: (240, 477)]) { frame, _ in
                if frame == 45 {
                    try expect(game.isRunning && !game.shouldExit, "Selecting Exit ended the game too early")
                }
            }
            try expect(!game.isRunning && game.shouldExit, "Activating Exit did not request shutdown")
            try game.finish()
            try expectScene(.stopped, in: game, after: "finishing")
            try expect(!game.isRunning, "Expected the game to stay stopped after Exit")
        }
        print("PASS: Two-step Exit")
    }

    private static func withStorage(_ test: (String, UserDefaults) throws -> Void) throws {
        let suite = "test.stolen.replay.\(UUID().uuidString)"
        guard let storage = UserDefaults(suiteName: suite) else { throw Failure(description: "Cannot create test storage") }
        defer { storage.removePersistentDomain(forName: suite) }
        try test(suite, storage)
    }

    private static func replay(_ game: Game, through lastFrame: Int, taps: [Int: (Int, Int)] = [:],
                               check: (Int, CGImage) throws -> Void = { _, _ in }) throws {
        for frame in 0...lastFrame {
            try autoreleasepool {
                if let (x, y) = taps[frame] {
                    try game.touch(x: x, y: y, pressed: true)
                    try game.touch(x: x, y: y, pressed: false)
                }
                try check(frame, game.advanceFrame())
            }
        }
    }

    private static func expectScene(_ scene: Scene, in game: Game, after action: String) throws {
        let state = game.globals[sceneSlot]
        try expect(state == scene.rawValue, "Expected \(scene) after \(action), found scene \(state)")
    }

    private static func expect(_ condition: @autoclosure () -> Bool, _ message: String) throws {
        guard condition() else { throw Failure(description: message) }
    }
}
