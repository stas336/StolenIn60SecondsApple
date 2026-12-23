import Foundation

@MainActor
enum MissionChecks {
    // The translated state stores planning and live play on the same map screen.
    private static let sceneSlot = 97

    private enum Scene: Int {
        case map = 1
        case menu = 2
        case office = 3
    }

    private enum Key: Int {
        case select = 53
        case right = 54
        case down = 56
    }

    static func run(game: Game) throws {
        let start = try position(in: game)
        try GameplayCheck.expect(game.mission.phase == .planning && game.mission.routes.clock == 0,
                                 "Expected Training to begin with an empty plan")

        try plotStep(.down, to: (start.column, start.row + 1), in: game)
        try plotStep(.right, to: (start.column + 1, start.row + 1), in: game)
        try press(.select, in: game)
        try GameplayCheck.expect(game.globals[sceneSlot] == Scene.menu.rawValue,
                                 "Selecting on the plan should open the Action menu")
        try press(.down, in: game)
        try press(.select, in: game) // Delete route.
        try advance(game, until: "deleting the route returns Antonio to the car") {
            game.globals[sceneSlot] == Scene.map.rawValue && game.mission.routes.clock == 0
        }
        try GameplayCheck.expect(try position(in: game) == start, "Deleting the route should reset Antonio's position")

        try plotStep(.down, to: (start.column, start.row + 1), in: game)
        let destination = (column: start.column, row: start.row + 2)
        try plotStep(.down, to: destination, in: game)
        try press(.select, in: game)
        try press(.select, in: game) // Exit Planning.
        try advance(game, until: "exiting planning opens the office") {
            game.globals[sceneSlot] == Scene.office.rawValue
        }
        try GameplayCheck.expect(game.mission.routes.clock == 2, "Exiting planning should retain both route steps")

        game.saveProgress()
        game.saveMission()
        // Captured from the previous port with Antonio's two-step Training route.
        let legacySave = Data(base64Encoded: "AQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABBGh0dAAAAAAAAAAAAAAAAHR0dAAAAAAAAAAAARkCAAAAAAAA")
        let record = game.storage.dictionary(forKey: "rms.path")?["1"] as? Data
        try GameplayCheck.expect(record != nil && record == legacySave, "The mission save bytes changed")
        let resumed = Game(resources: game.resources, storage: game.storage)
        try resumed.boot()
        let continueTaps = [25: (40, 610), 45: (240, 165), 65: (40, 610)]
        for frame in 0...100 {
            if let (x, y) = continueTaps[frame] {
                try resumed.touch(x: x, y: y, pressed: true)
                try resumed.touch(x: x, y: y, pressed: false)
            }
            _ = try resumed.advanceFrame()
        }
        try GameplayCheck.expect(resumed.globals[sceneSlot] == Scene.office.rawValue,
                                 "Continue should reopen the office with the saved plan")

        // The car is at the top right of the office. Select it, then activate it.
        for _ in 0..<2 {
            try resumed.touch(x: 407, y: 21, pressed: true)
            try resumed.touch(x: 407, y: 21, pressed: false)
            _ = try resumed.advanceFrame()
        }
        try advance(resumed, until: "the car starts Training and shows the mission brief") {
            resumed.mission.phase == .live && resumed.globals[sceneSlot] == Scene.menu.rawValue
        }
        try GameplayCheck.expect(try position(in: resumed) == start, "The live mission should start at the car")
        try press(.select, in: resumed)
        try advance(resumed, maxFrames: 150, until: "Antonio reaches the saved route's destination during the live mission") {
            try position(in: resumed) == destination && resumed.mission.routes.clock > 0
        }
        try GameplayCheck.expect(resumed.mission.phase == .live && resumed.globals[sceneSlot] == Scene.map.rawValue,
                                 "Expected the live mission to stay on the map while replaying the route")
        print("PASS: Training route editing, save and Continue, and live replay")
    }

    static func checkLinkedCampaignObjects(_ game: Game) throws {
        let expected = try game.mapCoordinateKey(3, 6)
        for column in [1, 3] {
            let tile = try game.mapCoordinateKey(column, 8)
            let link = try game.mappedValue(game.mission.map.links, for: tile)
            try GameplayCheck.expect(game.equal(link, expected), "Expected both campaign tiles to link to the same object")
            let target = try game.object(game.mappedValue(game.mission.map.objects, for: link))
            try GameplayCheck.expect(target[map: .column] == 3 && target[map: .row] == 6,
                                     "Expected the link to resolve to a placed map object")
        }
    }

    private static func plotStep(_ key: Key, to tile: (Int, Int), in game: Game) throws {
        let previousTime = game.mission.routes.clock
        try press(key, in: game)
        try advance(game, until: "Antonio reaches the plotted tile \(tile)") {
            try position(in: game) == tile
        }
        try GameplayCheck.expect(game.mission.routes.clock == previousTime + 1,
                                 "A planned step should add one second to the route")
    }

    private static func position(in game: Game) throws -> (column: Int, row: Int) {
        let member = try game.object(game.mission.crew.selectedMember)
        guard let column = member[crew: .column], let row = member[crew: .row] else {
            throw GameplayCheck.Failure(description: "The selected crew member has no position on the map")
        }
        return (column, row)
    }

    private static func press(_ key: Key, in game: Game) throws {
        try game.key(key.rawValue, pressed: true)
        try game.key(key.rawValue, pressed: false)
    }

    private static func advance(_ game: Game, maxFrames: Int = 30, until action: String,
                                _ reached: () throws -> Bool) throws {
        for _ in 0..<maxFrames {
            try autoreleasepool { _ = try game.advanceFrame() }
            if try reached() { return }
        }
        throw GameplayCheck.Failure(description: "Expected \(action) within \(maxFrames) frames")
    }
}
