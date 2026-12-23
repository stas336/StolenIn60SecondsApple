import CoreGraphics
import Foundation

@main
@MainActor
struct GameplayCheck {
    struct Failure: Error, CustomStringConvertible {
        let description: String
    }

    // These are fields in the translated game state.
    private static let crewSlot = 58
    private static let sceneSlot = 97
    private static let difficultySlot = 108
    private static let missionSlot = 145
    private static let balanceSlot = 149
    private static let menuSelectionSlot = 206
    private static let crewMemberIDField = 254
    private static let crewEquipmentField = 268
    private static let antonioID = 4
    private static let crowbarID = 104

    private enum Scene: Int {
        case stopped = -1
        case planning = 1
        case menu = 2
        case office = 3
    }

    // Key codes passed by the UIKit keyboard adapter to the game.
    private enum Key: Int {
        case up = 50
        case select = 53
        case down = 56
    }

    static func main() {
        let resources = URL(fileURLWithPath: "App/dat", isDirectory: true)
        let decodeMIDI = CommandLine.arguments.contains("--audio")
        let checks: [(String, @MainActor () throws -> Void)] = [
            ("Audio assets", { try AudioChecks.run(resources: resources, decodeMIDI: decodeMIDI) }),
            ("Core Graphics", { try GraphicsChecks.run(resources: resources) }),
            ("MIDP runtime", { try MIDPChecks.run(resources: resources) }),
            ("Training replay", { try checkTraining(resources) }),
            ("Campaign save", { try checkSave(resources) }),
            ("Save compatibility", { try SaveChecks.run(resources: resources) }),
            ("Exit", { try checkExit(resources) }),
        ]
        var failed = false
        for (name, check) in checks {
            do {
                try check()
            } catch {
                failed = true
                FileHandle.standardError.write(Data("FAIL [\(name)]: \(error)\n".utf8))
            }
        }
        if failed { exit(EXIT_FAILURE) }
    }

    private static func checkTraining(_ resources: URL) throws {
        try withStorage { _, storage in
            let game = Game(resources: resources, storage: storage)
            try game.boot()
            let keys: [Int: Key] = [25: .select, 45: .select, 55: .down, 60: .up, 65: .select]
            let taps: [Int: (Int, Int)] = [
                85: (40, 610), 105: (40, 610), 125: (40, 610), 145: (370, 300), 165: (370, 300),
                185: (40, 610), 205: (40, 610), 220: (132, 246), 235: (148, 370),
                250: (350, 400), 265: (350, 400), 280: (40, 610),
            ]
            try replay(game, through: 299, taps: taps, keys: keys) { frame, image in
                switch frame {
                case 20:
                    try expect(image.width == 480 && image.height == 640, "Expected a 480 × 640 canvas")
                    try expect(game.splashFrames.count == 2, "Expected both startup splashes")
                    game.advanceSplash()
                    try expect(game.splashFrames.count == 1, "Expected the first splash to advance")
                    game.advanceSplash()
                    try expect(game.splashFrames.isEmpty, "Expected the splash queue to be empty")
                    try expectScene(.menu, in: game, after: "startup")
                case 55:
                    try expect(game.globals[menuSelectionSlot] == 1,
                               "Down should select the second difficulty")
                case 60:
                    try expect(game.globals[menuSelectionSlot] == 0,
                               "Up should select Training again")
                case 65:
                    try expect(game.globals[difficultySlot] == -1 && game.globals[missionSlot] == 1,
                               "Select should start the first Training mission")
                    try expect(game.globals[balanceSlot] == 50, "Expected the Training budget to start at 50")
                case 145:
                    try expectScene(.office, in: game, after: "the first tap on Antonio")
                case 165:
                    try expectScene(.menu, in: game, after: "the second tap on Antonio")
                case 185:
                    try expectTrainingCrew(game, hasCrowbar: false)
                    try expect(game.globals[balanceSlot] == 50, "Hiring Antonio should leave 50 for equipment")
                case 220:
                    try expectTrainingCrew(game, hasCrowbar: true)
                    try expect(game.globals[balanceSlot] == 0, "Buying the crowbar should spend the Training budget")
                case 299:
                    try expectScene(.planning, in: game, after: "opening the first plan")
                default:
                    break
                }
            }
            try expect(game.isRunning, "Expected the game to be running in the planning screen")
            try game.pause()
            try expect(!game.isRunning && !game.shouldExit, "Expected pause to suspend the game")
            try game.pause()
            _ = try game.advanceFrame()
            try expectScene(.stopped, in: game, after: "pausing")
            try game.resume()
            try game.resume()
            _ = try game.advanceFrame()
            try expect(game.isRunning, "Expected resume to restart the game")
            try expectScene(.planning, in: game, after: "resuming")
            try expectTrainingCrew(game, hasCrowbar: true)
            print("PASS: Startup, keyboard menu navigation, Training crew and equipment, and pause/resume")
            try MissionChecks.run(game: game)
        }
    }

    private static func expectTrainingCrew(_ game: Game, hasCrowbar: Bool) throws {
        let crew = try game.object(game.globals[crewSlot]).data
        guard crew.count == 1 else {
            throw Failure(description: "Expected exactly one hired crew member, found \(crew.count)")
        }
        let member = try game.object(crew[0])
        try expect(member.fields[crewMemberIDField] == antonioID, "Expected Antonio in the Training crew")
        guard let inventory = member.fields[crewEquipmentField] else {
            throw Failure(description: "Expected Antonio to have an equipment inventory")
        }
        let tools = try game.object(inventory).data
        try expect(tools.contains(crowbarID) == hasCrowbar,
                   hasCrowbar ? "Expected Antonio to carry the crowbar" : "Antonio should start without a crowbar")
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

    static func withStorage(_ test: (String, UserDefaults) throws -> Void) throws {
        let suite = "test.stolen.replay.\(UUID().uuidString)"
        guard let storage = UserDefaults(suiteName: suite) else { throw Failure(description: "Cannot create test storage") }
        defer { storage.removePersistentDomain(forName: suite) }
        try test(suite, storage)
    }

    private static func replay(_ game: Game, through lastFrame: Int, taps: [Int: (Int, Int)] = [:],
                               keys: [Int: Key] = [:],
                               check: (Int, CGImage) throws -> Void = { _, _ in }) throws {
        for frame in 0...lastFrame {
            try autoreleasepool {
                if let key = keys[frame] {
                    try game.key(key.rawValue, pressed: true)
                    try game.key(key.rawValue, pressed: false)
                }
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

    static func expect(_ condition: @autoclosure () throws -> Bool, _ message: String) throws {
        guard try condition() else { throw Failure(description: message) }
    }

    static func expectFault(_ fault: Fault, _ message: String, _ operation: () throws -> Int) throws {
        do {
            _ = try operation()
        } catch {
            try expect((error as? Fault) == fault, "\(message) (expected \(fault), got \(error))")
            return
        }
        throw Failure(description: "\(message) (expected \(fault), no error was thrown)")
    }
}
