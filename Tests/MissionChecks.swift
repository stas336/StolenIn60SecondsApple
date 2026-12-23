import Foundation

@MainActor
enum MissionChecks {
    // The translated state stores planning and live play on the same map screen.
    private static let selectedCrewSlot = 57
    private static let liveMissionSlot = 61
    private static let sceneSlot = 97
    private static let routeClockSlot = 270
    private static let crewColumnField = 255
    private static let crewRowField = 256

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
        try GameplayCheck.expect(game.globals[liveMissionSlot] == 0 && game.globals[routeClockSlot] == 0,
                                 "Expected Training to begin with an empty plan")

        try plotStep(.down, to: (start.column, start.row + 1), in: game)
        try plotStep(.right, to: (start.column + 1, start.row + 1), in: game)
        try press(.select, in: game)
        try GameplayCheck.expect(game.globals[sceneSlot] == Scene.menu.rawValue,
                                 "Selecting on the plan should open the Action menu")
        try press(.down, in: game)
        try press(.select, in: game) // Delete route.
        try advance(game, until: "deleting the route returns Antonio to the car") {
            game.globals[sceneSlot] == Scene.map.rawValue && game.globals[routeClockSlot] == 0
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
        try GameplayCheck.expect(game.globals[routeClockSlot] == 2, "Exiting planning should retain both route steps")

        // The car is at the top right of the office. Select it, then activate it.
        for _ in 0..<2 {
            try game.touch(x: 407, y: 21, pressed: true)
            try game.touch(x: 407, y: 21, pressed: false)
            _ = try game.advanceFrame()
        }
        try advance(game, until: "the car starts Training and shows the mission brief") {
            game.globals[liveMissionSlot] == 1 && game.globals[sceneSlot] == Scene.menu.rawValue
        }
        try GameplayCheck.expect(try position(in: game) == start, "The live mission should start at the car")
        try press(.select, in: game)
        try advance(game, maxFrames: 150, until: "Antonio reaches the revised route's destination during the live mission") {
            try position(in: game) == destination && game.globals[routeClockSlot] > 0
        }
        try GameplayCheck.expect(game.globals[liveMissionSlot] == 1 && game.globals[sceneSlot] == Scene.map.rawValue,
                                 "Expected the live mission to stay on the map while replaying the route")
        print("PASS: Training route editing and live replay")
    }

    private static func plotStep(_ key: Key, to tile: (Int, Int), in game: Game) throws {
        let previousTime = game.globals[routeClockSlot]
        try press(key, in: game)
        try advance(game, until: "Antonio reaches the plotted tile \(tile)") {
            try position(in: game) == tile
        }
        try GameplayCheck.expect(game.globals[routeClockSlot] == previousTime + 1,
                                 "A planned step should add one second to the route")
    }

    private static func position(in game: Game) throws -> (column: Int, row: Int) {
        let member = try game.object(game.globals[selectedCrewSlot])
        guard let column = member.fields[crewColumnField], let row = member.fields[crewRowField] else {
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
