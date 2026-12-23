import Foundation

extension Game {
    func initializeMapObject(_ reference: Int, _ kind: Int, _ column: Int, _ row: Int,
                             _ orientation: Int, _ depleted: Int, _ value: Int, _ contents: Int) throws {
        let mapObject = try object(reference)
        mapObject[map: .liveProgress] = values([depleted == 0 ? 120 : 0, 8], "[B")
        mapObject[map: .kind] = kind
        mapObject[map: .column] = column
        mapObject[map: .row] = row
        mapObject[map: .orientation] = orientation
        mapObject[map: .value] = value
        mapObject[map: .contents] = contents
    }

    func resetMapObjectProgress(_ reference: Int, _ live: Int) throws {
        let mapObject = try object(reference)
        if live != 0 {
            mapObject[map: .workProgress] = 0
            mapObject[map: .workState] = 0
        } else {
            let progress = mapObject[map: .liveProgress] ?? 0
            try store(progress, 0, 120)
            try store(progress, 1, 8)
        }
    }

    func loadMapTileVariants() throws {
        var l0 = 0
        var l1 = 0
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var s9 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[81]
                if s0 == 0 { pc = 7; continue }
                return
            case 7:
                s0 = globals[243]
                s1 = 6
                s0 = try element(s0, s1)
                s0 = try object(s0).height
                s1 = globals[243]
                s2 = 6
                s1 = try element(s1, s2)
                s1 = try object(s1).width
                s0 = narrow32(s0 &* s1)
                s1 = 2304
                s0 = narrow32(s0 / (try divisor(s1)))
                l0 = s0
                s0 = 0
                l1 = s0
                pc = 33; continue
            case 33:
                s0 = l1
                s1 = globals[38]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 94; continue }
                s0 = 0
                l2 = s0
                pc = 43; continue
            case 43:
                s0 = l2
                s1 = globals[39]
                s2 = l1
                s1 = try element(s1, s2)
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 88; continue }
                s0 = globals[38]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                if s0 < s1 { pc = 88; continue }
                s0 = globals[38]
                s1 = l1
                s2 = globals[38]
                s3 = globals[39]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = l2
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s3 = try element(s3, s4)
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                l2 = narrow32(l2 &+ (1))
                pc = 43; continue
            case 88:
                l1 = narrow32(l1 &+ (1))
                pc = 33; continue
            case 94:
                s0 = globals[243]
                s1 = 5
                s0 = try element(s0, s1)
                s0 = try object(s0).height
                s1 = globals[243]
                s2 = 5
                s1 = try element(s1, s2)
                s1 = try object(s1).width
                s0 = narrow32(s0 &* s1)
                s1 = 2304
                s0 = narrow32(s0 / (try divisor(s1)))
                l0 = s0
                s0 = 0
                l1 = s0
                pc = 118; continue
            case 118:
                s0 = l1
                s1 = globals[252]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 406; continue }
                s0 = 0
                l2 = s0
                pc = 128; continue
            case 128:
                s0 = l2
                s1 = globals[42]
                s2 = l1
                s1 = try element(s1, s2)
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 400; continue }
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                if s0 < s1 { pc = 400; continue }
                s0 = globals[42]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = -1
                if s0 != s1 { pc = 204; continue }
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                s2 = globals[252]
                s3 = l1
                s2 = try element(s2, s3)
                s3 = 1
                s4 = globals[252]
                s5 = l1
                s4 = try element(s4, s5)
                s5 = 2
                s6 = globals[252]
                s7 = l1
                s6 = try element(s6, s7)
                s7 = 3
                s8 = l0
                s8 = narrow8(s8)
                (s6, s7, s8, s9) = (s8, s6, s7, s8)
                try store(s7, s8, narrow8(s9))
                (s4, s5, s6, s7) = (s6, s4, s5, s6)
                try store(s5, s6, narrow8(s7))
                (s2, s3, s4, s5) = (s4, s2, s3, s4)
                try store(s3, s4, narrow8(s5))
                try store(s0, s1, narrow8(s2))
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 4
                s2 = -1
                try store(s0, s1, narrow8(s2))
                pc = 400; continue
            case 204:
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                s2 = globals[252]
                s3 = globals[42]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = l2
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s3 = try element(s3, s4)
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 1
                s2 = globals[252]
                s3 = globals[42]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = l2
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s3 = try element(s3, s4)
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 2
                s2 = globals[252]
                s3 = globals[42]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = l2
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s3 = try element(s3, s4)
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 3
                s2 = globals[252]
                s3 = globals[42]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = l2
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s3 = try element(s3, s4)
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 5
                s2 = globals[252]
                s3 = l1
                s2 = try element(s2, s3)
                s3 = 5
                s2 = try element(s2, s3)
                s3 = 6
                s4 = globals[252]
                s5 = globals[42]
                s6 = l1
                s5 = try element(s5, s6)
                s6 = l2
                s7 = 1
                s6 = narrow32(s6 &+ s7)
                s5 = try element(s5, s6)
                s4 = try element(s4, s5)
                s5 = 5
                s4 = try element(s4, s5)
                s5 = 6
                s4 = try bitIsSet(s4, s5)
                s2 = try setBit(s2, s3, s4)
                try store(s0, s1, narrow8(s2))
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 5
                s2 = globals[252]
                s3 = l1
                s2 = try element(s2, s3)
                s3 = 5
                s2 = try element(s2, s3)
                s3 = 7
                s4 = globals[252]
                s5 = globals[42]
                s6 = l1
                s5 = try element(s5, s6)
                s6 = l2
                s7 = 1
                s6 = narrow32(s6 &+ s7)
                s5 = try element(s5, s6)
                s4 = try element(s4, s5)
                s5 = 5
                s4 = try element(s4, s5)
                s5 = 7
                s4 = try bitIsSet(s4, s5)
                s2 = try setBit(s2, s3, s4)
                try store(s0, s1, narrow8(s2))
                s0 = globals[252]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 6
                s2 = globals[252]
                s3 = globals[42]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = l2
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s3 = try element(s3, s4)
                s2 = try element(s2, s3)
                s3 = 6
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                l2 = narrow32(l2 &+ (1))
                pc = 128; continue
            case 400:
                l1 = narrow32(l1 &+ (1))
                pc = 118; continue
            case 406:
                s0 = 1
                globals[81] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func copyMapObjects(_ source: Int, _ destination: Int) throws {
        try clearCollection(destination)
        for handle in try object(source).data {
            let original = try object(handle)
            let column = original[map: .column] ?? 0
            let row = original[map: .row] ?? 0
            let copy = make("a")
            try initializeMapObject(copy, original[map: .kind] ?? 0, column, row, original[map: .orientation] ?? 0,
                                    0, original[map: .value] ?? 0, original[map: .contents] ?? 0)
            let duplicate = try object(copy)
            duplicate[map: .workProgress] = original[map: .workProgress] ?? 0
            duplicate[map: .workState] = original[map: .workState] ?? 0
            try setMappedValue(destination, copy, for: mapCoordinateKey(column, row))
        }
    }

    func copyMapLookup(_ source: Int, _ destination: Int) throws {
        try clearCollection(destination)
        let original = try object(source)
        let copy = try object(destination)
        copy.keys = original.keys
        copy.data = original.data
    }

    func resetMissionObjects(_ resetRecordedProgress: Int) throws {
        for handle in try object(mission.map.objects).data {
            try resetMapObjectProgress(handle, resetRecordedProgress)
        }
    }

    func centerMapGrid() throws {
        globals[20] = narrow32(globals[16] / 48 &- 1 &- (globals[20] % 2))
        globals[21] = narrow32(globals[17] / 48 &- 1 &- (globals[21] % 2))
    }

    @discardableResult func mapCoordinateKey(_ column: Int, _ row: Int) throws -> Int {
        let key = make("Integer")
        try object(key).number = narrow32((column &<< 8) | row)
        return key
    }

    func loadMissionMap(_ missionID: Int) throws {
        let layout = try missionLayout(for: missionID)
        guard let width = layout.tiles.first?.count, width > 0,
              layout.tiles.allSatisfy({ $0.count == width }) else { throw Fault.format }
        let rules = try object(element(globals[43], missionID - 1)).data
        let mapObjects = mission.map.objects
        let objectLinks = mission.map.links

        try clearCollection(mapObjects)
        try clearCollection(mission.map.changedObjects)
        try clearCollection(objectLinks)

        mission.map.width = width
        mission.map.height = layout.tiles.count
        // The resource is organized by row. The game indexes the map by column.
        mission.map.columns = values((0..<width).map { column in
            values(layout.tiles.map { $0[column] }, "[B")
        })

        for entry in layout.objects {
            let handle = make("a")
            try initializeMapObject(handle, entry.kind, entry.column, entry.row, entry.orientation,
                                    entry.depleted ? 1 : 0, entry.value, entry.contents)
            try setMappedValue(mapObjects, handle, for: mapCoordinateKey(entry.column, entry.row))
        }

        for link in layout.objectLinks {
            let target = try mapCoordinateKey(link.object.column, link.object.row)
            for tile in link.tiles {
                try setMappedValue(objectLinks, target, for: mapCoordinateKey(tile.column, tile.row))
            }
        }

        mission.map.getawayColumn = layout.getaway.column
        mission.map.getawayRow = layout.getaway.row
        mission.remainingTime = layout.timeLimit
        mission.requiredLoot = values([0] + [1, 2, 3, 4, 5, 11].map { narrow32(rules[$0] &* 100) })
        mission.remainingFee = narrow32(rules[6] &* 100)
        if globals[108] == -1 { globals[149] = rules[12] }

        var l2 = 0
        var l3 = 0
        var l4 = 0
        var l5 = 0
        var l6 = 0
        var l7 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var pc = 557
        while true {
            switch pc {
            case 557:
                s0 = 6
                s0 = try array(s0, "array")
                mission.availableLoot = s0
                s0 = make("Hashtable")
                s1 = s0
                l2 = s0
                s0 = mission.map.objects
                s0 = try itemIterator(s0)
                l6 = s0
                pc = 580; continue
            case 580:
                s0 = l6
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 798; continue }
                s0 = l6
                s0 = try nextItem(s0)
                l4 = s0
                s0 = 3
                s0 = try array(s0, "array")
                l5 = s0
                s0 = l4
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 <= 0 { pc = 580; continue }
                s0 = l4
                s0 = try object(s0)[map: .value] ?? 0
                if s0 == 0 { pc = 580; continue }
                s0 = globals[252]
                s1 = l4
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 4
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 580; continue }
                s0 = l4
                s0 = try object(s0)[map: .value] ?? 0
                s1 = l4
                s1 = try object(s1)[map: .contents] ?? 0
                s0 = try mapCoordinateKey(s0, s1)
                l3 = s0
                s0 = l2
                s1 = l3
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 747; continue }
                s0 = l2
                s1 = l3
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l5 = s1
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = l4
                s4 = try object(s4)[map: .contents] ?? 0
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = 1
                s2 = make("Integer")
                s3 = s2
                s4 = l5
                s5 = 1
                s4 = try element(s4, s5)
                s4 = try object(s4).number
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = 2
                s2 = make("Integer")
                s3 = s2
                s4 = l5
                s5 = 1
                s4 = try element(s4, s5)
                s4 = try object(s4).number
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l2
                s1 = l3
                s0 = try removeMappedValue(s0, for: s1)
                s0 = l2
                s1 = l3
                s2 = l5
                s0 = try setMappedValue(s0, s2, for: s1)
                pc = 580; continue
            case 747:
                s0 = l5
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = l4
                s4 = try object(s4)[map: .contents] ?? 0
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = 1
                s2 = make("Integer")
                s3 = s2
                s4 = 1
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = 2
                s2 = make("Integer")
                s3 = s2
                s4 = 1
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l2
                s1 = l3
                s2 = l5
                s0 = try setMappedValue(s0, s2, for: s1)
                pc = 580; continue
            case 798:
                s0 = mission.map.objects
                s0 = try itemIterator(s0)
                l6 = s0
                pc = 806; continue
            case 806:
                s0 = l6
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 1160; continue }
                s0 = l6
                s0 = try nextItem(s0)
                s1 = s0
                l4 = s1
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 <= 0 { pc = 806; continue }
                s0 = l4
                s0 = try object(s0)[map: .value] ?? 0
                if s0 == 0 { pc = 806; continue }
                s0 = globals[252]
                s1 = l4
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 4
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 806; continue }
                s0 = l4
                s0 = try object(s0)[map: .value] ?? 0
                s1 = l4
                s1 = try object(s1)[map: .contents] ?? 0
                s0 = try mapCoordinateKey(s0, s1)
                l3 = s0
                s0 = l2
                s1 = l3
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 806; continue }
                s0 = l2
                s1 = l3
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l5 = s1
                s1 = 1
                s0 = try element(s0, s1)
                s0 = try object(s0).number
                s1 = 1
                if s0 <= s1 { pc = 1087; continue }
                s0 = l4
                s1 = 0
                try object(s0)[map: .contents] = s1
                s0 = l5
                s1 = 1
                s0 = try element(s0, s1)
                s0 = try object(s0).number
                s1 = 2
                if s0 != s1 { pc = 988; continue }
                s0 = l5
                s1 = 2
                s0 = try element(s0, s1)
                s0 = try object(s0).number
                s1 = 2
                if s0 != s1 { pc = 988; continue }
                s0 = 0
                s1 = 2
                s0 = try randomInRange(s0, s1)
                s1 = s0
                l7 = s1
                s1 = 1
                if s0 != s1 { pc = 966; continue }
                s0 = l4
                s1 = 0
                s2 = l5
                s3 = 0
                s2 = try element(s2, s3)
                s2 = try object(s2).number
                s1 = try randomInRange(s1, s2)
                s1 = narrow8(s1)
                try object(s0)[map: .contents] = s1
                pc = 1026; continue
            case 966:
                s0 = l7
                s1 = 2
                if s0 != s1 { pc = 985; continue }
                s0 = l4
                s1 = l5
                s2 = 0
                s1 = try element(s1, s2)
                s1 = try object(s1).number
                s1 = narrow8(s1)
                try object(s0)[map: .contents] = s1
                pc = 985; continue
            case 985:
                pc = 1026; continue
            case 988:
                s0 = 0
                s1 = 1
                s0 = try randomInRange(s0, s1)
                s1 = 1
                if s0 != s1 { pc = 1026; continue }
                s0 = l4
                s1 = 0
                s2 = l5
                s3 = 0
                s2 = try element(s2, s3)
                s2 = try object(s2).number
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s1 = try randomInRange(s1, s2)
                s2 = l5
                s3 = 0
                s2 = try element(s2, s3)
                s2 = try object(s2).number
                s1 = min(s1, s2)
                s1 = narrow8(s1)
                try object(s0)[map: .contents] = s1
                pc = 1026; continue
            case 1026:
                s0 = l5
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = l5
                s5 = 0
                s4 = try element(s4, s5)
                s4 = try object(s4).number
                s5 = l4
                s5 = try object(s5)[map: .contents] ?? 0
                s4 = narrow32(s4 &- s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = 1
                s2 = make("Integer")
                s3 = s2
                s4 = l5
                s5 = 1
                s4 = try element(s4, s5)
                s4 = try object(s4).number
                s5 = 1
                s4 = narrow32(s4 &- s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l2
                s1 = l3
                s0 = try removeMappedValue(s0, for: s1)
                s0 = l2
                s1 = l3
                s2 = l5
                s0 = try setMappedValue(s0, s2, for: s1)
                pc = 806; continue
            case 1087:
                s0 = l5
                s1 = 1
                s0 = try element(s0, s1)
                s0 = try object(s0).number
                s1 = 1
                if s0 != s1 { pc = 1151; continue }
                s0 = l4
                s1 = l5
                s2 = 0
                s1 = try element(s1, s2)
                s1 = try narrow8(object(s1).number)
                try object(s0)[map: .contents] = s1
                s0 = l5
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = 0
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = 1
                s2 = make("Integer")
                s3 = s2
                s4 = 0
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l2
                s1 = l3
                s0 = try removeMappedValue(s0, for: s1)
                s0 = l2
                s1 = l3
                s2 = l5
                s0 = try setMappedValue(s0, s2, for: s1)
                pc = 806; continue
            case 1151:
                s0 = l4
                s1 = 0
                try object(s0)[map: .contents] = s1
                pc = 806; continue
            case 1160:
                s0 = mission.map.objects
                s0 = try itemIterator(s0)
                l6 = s0
                pc = 1168; continue
            case 1168:
                s0 = l6
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 1275; continue }
                s0 = l6
                s0 = try nextItem(s0)
                l4 = s0
                s0 = globals[252]
                s1 = l4
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 4
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 1168; continue }
                s0 = l4
                s0 = try object(s0)[map: .value] ?? 0
                s1 = 6
                if s0 >= s1 { pc = 1168; continue }
                s0 = mission.availableLoot
                s1 = 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = l4
                s3 = try object(s3)[map: .contents] ?? 0
                s4 = globals[45]
                s5 = l4
                s5 = try object(s5)[map: .value] ?? 0
                s4 = try element(s4, s5)
                s5 = 0
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                s0 = mission.availableLoot
                s1 = l4
                s1 = try object(s1)[map: .value] ?? 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = l4
                s3 = try object(s3)[map: .contents] ?? 0
                s4 = globals[45]
                s5 = l4
                s5 = try object(s5)[map: .value] ?? 0
                s4 = try element(s4, s5)
                s5 = 0
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                pc = 1168; continue
            case 1275:
                let lootTotals = try object(mission.availableLoot)
                lootTotals.data[0] = lootTotals.data[0] / 1000 * 1000
                mission.remainingTime = try narrow32(rules[0] &+ randomInRange(0, 10))
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func mapTileSprite(_ a0: Int, _ a1: Int, _ a2: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        var l3 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                if s0 < 0 { pc = 81; continue }
                s0 = l0
                s1 = mission.map.width
                if s0 >= s1 { pc = 81; continue }
                s0 = l1
                if s0 < 0 { pc = 81; continue }
                s0 = l1
                s1 = mission.map.height
                if s0 >= s1 { pc = 81; continue }
                s0 = mission.map.columns
                s1 = l0
                s0 = try element(s0, s1)
                s1 = l1
                s0 = try element(s0, s1)
                s1 = s0
                l3 = s1
                s1 = 12
                if s0 > s1 { pc = 38; continue }
                s0 = l3
                return s0
            case 38:
                s0 = mission.map.objects
                s1 = l0
                s2 = l1
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l4 = s1
                if s0 == 0 { pc = 79; continue }
                s0 = l4
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 1
                if s0 == s1 { pc = 76; continue }
                s0 = l4
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 2
                if s0 != s1 { pc = 79; continue }
                pc = 76; continue
            case 76:
                s0 = 12
                l3 = s0
                pc = 79; continue
            case 79:
                s0 = l3
                return s0
            case 81:
                s0 = l2
                if s0 == 0 { pc = 88; continue }
                s0 = 12
                return s0
            case 88:
                s0 = 16
                return s0
            default: throw Fault.game
            }
        }
    }

    func initializeMissionState() throws {
        var s0 = 0
        var s1 = 0
        var s10 = 0
        var s11 = 0
        var s12 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var s9 = 0
        s0 = -1
        globals[26] = s0
        s0 = 1
        globals[29] = s0
        s0 = 1
        globals[31] = s0
        s0 = 2
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([-1, 0, 1, 0], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([0, -1, 0, 1], "array")
        try store(s1, s2, s3)
        globals[33] = s0
        s0 = 2
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([-1, 1, 1, -1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([-1, -1, 1, 1], "array")
        try store(s1, s2, s3)
        globals[34] = s0
        s0 = values([-6, 0, -4, 0, -3, 0, -2, 0, -1, 0, -1, 0], "[B")
        globals[35] = s0
        s0 = values([0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5], "array")
        globals[37] = s0
        s0 = 16
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([8, 8, 9, 9, 10, 10, 11, 11, 10, 10, 9, 9], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([168, 168, 169, 169, 170, 170, 171, 171, 171, 171, 170, 170], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([137, 137, 137, 138, 138, 138, 139, 139, 139, 138, 138, 138], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([24, 24, 25, 25, 26, 26, 27, 27, 27, 27, 26, 26], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([40, 40, 41, 42, 43, 43, 43, 43, 42, 42, 41, 41], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([88, 89, 90, 91, 88, 89, 90, 91, 88, 89, 90, 91], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([184, 184, 185, 185, 186, 186, 185, 185, 186, 186, 187, 187], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([56, 56, 57, 57, 58, 58, 59, 59, 57, 57, 59, 59], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([120, 120, 120, 120, 123, 123, 123, 123, 121, 121, 121, 121], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([152, 153, 152, 153, 152, 153, 154, 155, 154, 155, 154, 155], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([104, 104, 105, 105, 106, 106, 107, 107, 106, 106, 105, 105], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([72, 72, 73, 73, 74, 74, 75, 75, 74, 74, 73, 73], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([6], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([136], "array")
        try store(s1, s2, s3)
        globals[38] = s0
        s0 = 16
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([0], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([3, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([4, 6, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([6, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([7, 9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([8, 9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([10, 9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([11, 7, 9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([12, 9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([13, 9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([14], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([15, 14], "array")
        try store(s1, s2, s3)
        globals[39] = s0
        s0 = 2
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([1, 0, 1, 0, -1], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([1, -1, -1, 1, 1], "[B")
        try store(s1, s2, s3)
        globals[40] = s0
        s0 = 5
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = 3
        s3 = try array(s3, "array")
        s4 = s3
        s5 = 0
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 0
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 1
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 1
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 2
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 0
        s11 = 1
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = 3
        s3 = try array(s3, "array")
        s4 = s3
        s5 = 0
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 3
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 1
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 0
        s11 = 3
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 2
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 0
        s11 = 3
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = 3
        s3 = try array(s3, "array")
        s4 = s3
        s5 = 0
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 0
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 1
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 3
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 2
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 0
        s11 = 3
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = 3
        s3 = try array(s3, "array")
        s4 = s3
        s5 = 0
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 1
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 1
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 0
        s11 = 1
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 2
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 0
        s11 = 1
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = 3
        s3 = try array(s3, "array")
        s4 = s3
        s5 = 0
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 2
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 1
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 1
        s11 = 1
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        s4 = s3
        s5 = 2
        s6 = make("i")
        s7 = s6
        s8 = 0
        s9 = 0
        s10 = 0
        s11 = 1
        s12 = 0
        try initializeRouteStep(s7, s8, s9, s10, s11, s12)
        try store(s4, s5, s6)
        try store(s1, s2, s3)
        globals[41] = s0
        s0 = 29
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([1], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([2, 1], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([3], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([4], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([5], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([6], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([7, 3], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([8, 3], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([9], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([11], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([12], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([13], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([14, 13], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([15, 14, 13], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 16
        s3 = values([16, 23], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 17
        s3 = values([-1], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 18
        s3 = values([18, 23], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 19
        s3 = values([-1], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 20
        s3 = values([-1], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 21
        s3 = values([21, 26, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 22
        s3 = values([22], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 23
        s3 = values([23], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 24
        s3 = values([24, 23], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 25
        s3 = values([-1], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 26
        s3 = values([26, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 27
        s3 = values([27, 26, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 28
        s3 = values([28, 5], "[B")
        try store(s1, s2, s3)
        globals[42] = s0
        s0 = 26
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 50, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 9], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([500, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 50, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 10], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([500, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 50, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 11], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([500, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 300, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 12], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([500, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 11100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 13], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([140, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1800, 1, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 14], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([140, 0, 3, 0, 5, 0, 9, 0, 0, 0, 1, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 15, 35], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([200, 12, 5, 0, 15, 0, 22, 0, 1, 0, 1, 10, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 16, 36], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([260, 0, 0, 50, 40, 0, 30, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 17], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([250, 0, 30, 60, 20, 0, 50, 0, 1, 1, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 18], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([160, 100, 0, 0, 0, 0, 50, 1, 0, 0, 1, 30, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 19, 37], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([320, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 40, 0, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 20, 38], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([230, 0, 0, 0, 10, 250, 70, 1, 1, 1, 1, 0, 0, 1, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 1, 21], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([150, 0, 43, 50, 10, 0, 35, 0, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 33], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([200, 45, 26, 0, 3, 0, 60, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0, 1, 1, 22], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([320, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 23], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 16
        s3 = values([150, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 26], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 17
        s3 = values([185, 0, 0, 0, 65, 0, 50, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 24], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 18
        s3 = values([210, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 45, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 32, 39], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 19
        s3 = values([340, 0, 0, 0, 0, 150, 80, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 25], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 20
        s3 = values([180, 0, 70, 0, 40, 0, 60, 0, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 28], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 21
        s3 = values([110, 0, 0, 70, 0, 0, 55, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 31], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 22
        s3 = values([240, 0, 0, 0, 0, 0, 70, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 27], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 23
        s3 = values([135, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 30], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 24
        s3 = values([130, 100, 0, 0, 0, 0, 50, 1, 0, 0, 0, 0, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 0, 0, 1, 29], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 25
        s3 = values([170, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 50, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 34, 40], "array")
        try store(s1, s2, s3)
        globals[43] = s0
        s0 = 5
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([18, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([30, 20, 30], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([25, 15, 12], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([22, 12, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([20, 10, 8], "[B")
        try store(s1, s2, s3)
        globals[44] = s0
        s0 = 6
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([0, 0], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([1000, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([1000, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([1000, 0], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([1000, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([1000, 3], "array")
        try store(s1, s2, s3)
        globals[45] = s0
        s0 = 6
        s0 = try array(s0, "array")
        mission.availableLoot = s0
        s0 = 7
        s0 = try array(s0, "array")
        mission.requiredLoot = s0
        s0 = make("Hashtable")
        s1 = s0
        mission.map.objects = s0
        s0 = make("Hashtable")
        s1 = s0
        mission.map.changedObjects = s0
        s0 = make("Hashtable")
        s1 = s0
        mission.map.savedChanges = s0
        s0 = make("Hashtable")
        s1 = s0
        mission.map.links = s0
        s0 = make("Hashtable")
        s1 = s0
        mission.map.savedLinks = s0
        s0 = make("Vector")
        s1 = s0
        mission.crew.members = s0
        s0 = make("Vector")
        s1 = s0
        mission.crew.savedMembers = s0
        s0 = values([116, 116, 116], "[B")
        globals[60] = s0
        s0 = values([0, 16711680, 65280, 255, 16711935], "array")
        globals[68] = s0
        s0 = globals[251]
        s1 = 14
        s0 = try element(s0, s1)
        s1 = 2
        s0 = try element(s0, s1)
        s0 = narrow32(0 &- s0)
        globals[76] = s0
        s0 = 0
        globals[80] = s0
        return
    }
}
