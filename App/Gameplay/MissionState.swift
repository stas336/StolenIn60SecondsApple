struct MissionState {
    enum Phase: Int {
        case planning
        case live
    }

    struct Map {
        var width = 0
        var height = 0
        var columns = 0
        var objects = 0
        var changedObjects = 0
        var savedChanges = 0
        var links = 0
        var savedLinks = 0
        var getawayColumn = 0
        var getawayRow = 0
    }

    struct Crew {
        var selectedIndex = 0
        var previousIndex = 0
        var selectedMember = 0
        var members = 0
        var savedMembers = 0
    }

    struct Routes {
        var clock = 0
        var stepIndices = 0
    }

    var map = Map()
    var crew = Crew()
    var routes = Routes()
    var phase = Phase.planning
    var remainingTime = 0
    var savedTime = 0
    var availableLoot = 0
    var requiredLoot = 0
    var remainingFee = 0

    // Some gameplay routines still pass the original integer code between states.
    var phaseCode: Int {
        get { phase.rawValue }
        set { phase = Phase(rawValue: newValue) ?? .planning }
    }

    var retainedHandles: [Int] {
        [map.columns, map.objects, map.changedObjects, map.savedChanges, map.links, map.savedLinks,
         crew.selectedMember, crew.members, crew.savedMembers, routes.stepIndices, availableLoot, requiredLoot]
    }
}

enum MapObjectField: Int {
    case kind = 7
    case column = 8
    case row = 9
    case orientation = 10
    case workProgress = 11
    case workState = 12
    case liveProgress = 13
    case value = 14
    case contents = 15
}

enum CrewField: Int {
    case id = 254
    case column = 255
    case row = 256
    case direction = 257
    case action = 258
    case carriedWeight = 262
    case route = 265
    case actionTarget = 266
    case loot = 267
    case equipment = 268
}

struct RouteStep {
    var column = 0
    var row = 0
    // The save format stores action, direction, and movement in this byte.
    var packedFlags = 0

    var action: Int {
        get { packedFlags & 0x07 }
        set { packedFlags = narrow8((packedFlags & 0xF8) &+ newValue) }
    }

    var direction: Int {
        get { (packedFlags & 0x18) >> 3 }
        set { packedFlags = narrow8((packedFlags & 0xE7) &+ (newValue &<< 3)) }
    }

    var movement: Int {
        get { (packedFlags & 0x60) >> 5 }
        set { packedFlags = narrow8((packedFlags & 0x9F) &+ (newValue &<< 5)) }
    }
}
