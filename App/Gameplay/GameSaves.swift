import Foundation

extension Game {
    func loadOptions() {
        let store = RecordStore(storage: storage, name: "option")
        store.createIfNeeded()
        if store.count == 0 {
            globals[173] = 1
        } else if let saved = try? store.read(1), let options = try? object(globals[170]) {
            for (index, value) in zip(options.data.indices, saved) {
                options.data[index] = value == 1 ? 1 : 0
            }
        }
    }

    func keepHighScoresLocal() throws {
        let scores = loadHighScores()
        globals[129] = scores
        try saveHighScores(element(scores, 0), element(scores, 1))
    }

    @MainActor
    private struct CampaignSave {
        let difficulty: Int
        let mission: Int
        let balance: Int
        let crewIDs: [Int]
        let attempts: Int

        static func read(from store: RecordStore) throws -> Self {
            var progress = BinaryReader(try store.read(1))
            let difficulty = try progress.byte()
            let mission = try progress.byte()
            let balance = try progress.int()
            let crewCount = try progress.count()
            let crewIDs = try progress.take(crewCount).map { Int(Int8(bitPattern: $0)) }
            var attempts = BinaryReader(try store.read(2))
            return Self(difficulty: difficulty, mission: mission, balance: balance,
                        crewIDs: crewIDs, attempts: try attempts.byte())
        }

        func write(to store: RecordStore) {
            var progress = BinaryWriter()
            progress.byte(difficulty)
            progress.byte(mission)
            progress.int(balance)
            progress.byte(crewIDs.count)
            for id in crewIDs { progress.byte(id) }
            store.write([1: progress.data, 2: Data([UInt8(truncatingIfNeeded: attempts)])],
                        advancingNextID: store.count == 0)
        }
    }

    private var campaignStore: RecordStore { RecordStore(storage: storage, name: "save1") }

    func loadProgress() {
        guard let save = try? CampaignSave.read(from: campaignStore),
              let missions = try? object(globals[43]).data, missions.indices.contains(save.mission - 1),
              let crew = try? save.crewIDs.map({ try element(globals[142], $0) }),
              let roster = try? object(globals[143]) else { return }

        let previousMission = globals[145]
        globals[108] = save.difficulty
        globals[145] = save.mission
        globals[149] = save.balance
        do {
            if save.mission == previousMission {
                try clearCollection(mission.map.changedObjects)
                try resetMissionObjects(1)
            } else {
                try loadMissionMap(save.mission)
            }
        } catch {
            return
        }
        roster.data = crew
        globals[163] = save.attempts
    }

    func saveProgress() {
        guard let roster = try? object(globals[143]).data,
              let crewIDs = try? roster.map({ try object($0)[crew: .id] ?? 0 }) else { return }

        CampaignSave(difficulty: globals[108], mission: globals[145], balance: globals[149],
                     crewIDs: crewIDs, attempts: globals[163]).write(to: campaignStore)
        globals[95] = 1
    }

    func saveRemainingAttempts() {
        let attempts = Data([UInt8(truncatingIfNeeded: globals[163])])
        campaignStore.write([2: attempts], advancingNextID: false)
    }

    func deleteCampaignSave() {
        campaignStore.delete()
        globals[95] = 0
    }

    func hasSaveRecords(_ slot: Int) -> Int {
        RecordStore(storage: storage, name: "save\(slot)").count > 0 ? 1 : 0
    }

    func saveOptions() {
        let store = RecordStore(storage: storage, name: "option")
        guard store.exists, let options = try? object(globals[170]).data else { return }
        store.write([1: Data(options.map { $0 == 0 ? 0 : 1 })], advancingNextID: false)
    }

    func saveHighScores(_ names: Int, _ scores: Int) {
        var writer = BinaryWriter()
        do {
            for index in 0..<5 {
                let name = try element(names, index)
                for glyph in 0..<5 {
                    writer.short(try element(name, glyph))
                }
            }
            for index in 0..<5 {
                writer.int(try element(scores, index))
            }
        } catch {
            return
        }

        let store = RecordStore(storage: storage, name: "winner")
        if store.count == 0 {
            store.append(writer.data)
        } else {
            store.write([1: writer.data], advancingNextID: false)
        }
    }

    func loadHighScores() -> Int {
        let store = RecordStore(storage: storage, name: "winner")
        guard let data = try? store.read(1) else { return values([], "Vector") }
        var reader = BinaryReader(data)
        do {
            let names = try (0..<5).map { _ in
                values(try (0..<5).map { _ in try reader.short() })
            }
            let scores = try (0..<5).map { _ in try reader.int() }
            return values([values(names), values(scores)], "Vector")
        } catch {
            return values([], "Vector")
        }
    }

    private var missionStore: RecordStore { RecordStore(storage: storage, name: "path") }

    func deleteMissionSave() {
        missionStore.delete()
    }

    func saveMission() {
        guard let payload = try? missionSaveData() else { return }
        // Replace the record only after the complete payload has been encoded.
        missionStore.replaceWithSingleRecord(payload)
    }

    private func missionSaveData() throws -> Data {
        var writer = BinaryWriter()
        writer.byte(globals[145])
        writer.int(globals[149])
        writer.byte(globals[69])
        for amount in try object(mission.requiredLoot).data { writer.int(amount) }
        writer.int(mission.remainingFee)

        let members = try object(mission.crew.members).data
        writer.byte(members.count)
        for handle in members {
            let member = try object(handle)
            writer.byte(member[crew: .id] ?? 0)
            writer.bytes(try binary(member[crew: .equipment] ?? 0))
            for amount in try object(member[crew: .loot] ?? 0).data { writer.short(amount) }
        }
        let catalog = try object(globals[142]).data
        guard let getawayDriver = catalog.first else { throw Fault.format }
        writer.bytes(try binary(object(getawayDriver)[crew: .equipment] ?? 0))

        let roster = try object(globals[143]).data
        writer.byte(roster.count)
        for handle in roster { writer.byte(try object(handle)[crew: .id] ?? 0) }

        for handle in catalog.dropFirst() {
            let route = try object(object(handle)[crew: .route] ?? 0).data
            let runs = try packedRouteRuns(route)
            writer.short(runs.count)
            for run in runs {
                writer.byte(run.flags)
                writer.byte(run.count)
            }
        }

        for mapObject in try baseObjectsInSaveOrder() {
            writer.short(mapObject[map: .workProgress] ?? 0)
            writer.short(mapObject[map: .workState] ?? 0)
            writer.byte(mapObject[map: .contents] ?? 0)
        }

        let changes = try object(mission.map.changedObjects).data
        writer.byte(changes.count)
        for handle in changes {
            let mapObject = try object(handle)
            writer.byte(mapObject[map: .column] ?? 0)
            writer.byte(mapObject[map: .row] ?? 0)
            writer.short(mapObject[map: .workProgress] ?? 0)
            writer.short(mapObject[map: .workState] ?? 0)
            writer.byte(mapObject[map: .value] ?? 0)
        }
        return writer.data
    }

    private func packedRouteRuns(_ route: [Int]) throws -> [(flags: Int, count: Int)] {
        guard route.count > 1, let first = route.first else { return [] }
        var flags = try object(first).routeStep.packedFlags
        var count = -1
        var runs: [(flags: Int, count: Int)] = []
        // The last route entry is the starting point for the next action. The format stores completed runs.
        for handle in route {
            let nextFlags = try object(handle).routeStep.packedFlags
            count += 1
            if flags != nextFlags || count == 126 {
                runs.append((flags, count))
                flags = nextFlags
                count = 0
            }
        }
        return runs
    }

    private func baseObjectsInSaveOrder() throws -> [GameObject] {
        var result: [GameObject] = []
        for column in 0..<mission.map.width {
            for row in 0..<mission.map.height {
                let key = try mapCoordinateKey(column, row)
                let handle = try mappedValue(mission.map.objects, for: key)
                if handle != 0 { result.append(try object(handle)) }
            }
        }
        return result
    }

    func loadMissionSave() throws {
        do {
            var reader = BinaryReader(try missionStore.read(1))
            guard try reader.byte() == globals[145] else { return }
            try restoreMissionSave(&reader)
        } catch {
            let campaignMission = globals[145]
            globals[145] = -1
            loadProgress()
            if globals[145] == -1 { globals[145] = campaignMission }
            try clearCollection(mission.crew.members)
            for handle in try object(globals[142]).data {
                try resetCrewRoute(handle)
                try clearCrewEquipment(handle, 0)
                try clearCrewLoot(handle)
                try object(handle)[crew: .carriedWeight] = 0
            }
        }
    }

    private func restoreMissionSave(_ reader: inout BinaryReader) throws {
        globals[149] = try reader.int()
        globals[69] = try reader.byte()
        let requirements = try object(mission.requiredLoot)
        requirements.data = try requirements.data.map { _ in try reader.int() }
        mission.remainingFee = try reader.int()

        let catalog = try object(globals[142]).data
        let members = try object(mission.crew.members)
        members.data.removeAll()
        let memberCount = try reader.count()
        for _ in 0..<memberCount {
            let handle = try savedCrewMember(reader.byte(), from: catalog)
            let member = try object(handle)
            try restoreEquipment(member, from: &reader)
            let loot = try object(member[crew: .loot] ?? 0)
            loot.data = try loot.data.map { _ in try reader.short() }
            try updateCrewEquipmentWeight(handle)
            members.data.append(handle)
        }

        let getawayDriver = try savedCrewMember(0, from: catalog)
        try restoreEquipment(object(getawayDriver), from: &reader)
        try updateCrewEquipmentWeight(getawayDriver)

        let rosterCount = try reader.count()
        try object(globals[143]).data = (0..<rosterCount).map { _ in
            try savedCrewMember(reader.byte(), from: catalog)
        }
        for handle in catalog.dropFirst() {
            try restoreRoute(for: handle, from: &reader)
        }

        for mapObject in try baseObjectsInSaveOrder() {
            mapObject[map: .workProgress] = try reader.short()
            mapObject[map: .workState] = try reader.short()
            mapObject[map: .contents] = try reader.byte()
        }

        let changes = mission.map.changedObjects
        try clearCollection(changes)
        let changeCount = try reader.count()
        for _ in 0..<changeCount {
            let handle = make("a")
            let column = try reader.byte()
            let row = try reader.byte()
            try initializeMapObject(handle, 9, column, row, 3, 0, 0, 0)
            let mapObject = try object(handle)
            mapObject[map: .workProgress] = try reader.short()
            mapObject[map: .workState] = try reader.short()
            mapObject[map: .value] = try reader.byte()
            try setMappedValue(changes, handle, for: mapCoordinateKey(column, row))
        }
    }

    private func savedCrewMember(_ id: Int, from catalog: [Int]) throws -> Int {
        guard catalog.indices.contains(id) else { throw Fault.format }
        return catalog[id]
    }

    private func restoreEquipment(_ member: GameObject, from reader: inout BinaryReader) throws {
        let equipment = try object(member[crew: .equipment] ?? 0)
        equipment.data = try reader.take(equipment.data.count).map { Int(Int8(bitPattern: $0)) }
    }

    private func restoreRoute(for handle: Int, from reader: inout BinaryReader) throws {
        try resetCrewRoute(handle)
        let runCount = try reader.short()
        guard runCount >= 0, runCount <= reader.remaining / 2 else { throw Fault.format }
        guard runCount > 0 else { return }

        let member = try object(handle)
        let route = try object(member[crew: .route] ?? 0)
        var column = mission.map.getawayColumn
        var row = mission.map.getawayRow
        var action = 0
        var direction = 0
        for _ in 0..<runCount {
            let flags = try reader.byte()
            let stepCount = try reader.count()
            guard stepCount <= 126 else { throw Fault.format }
            for _ in 0..<stepCount {
                guard let last = route.data.last else { throw Fault.format }
                let step = try object(last)
                step.routeStep = RouteStep(column: column, row: row, packedFlags: flags)
                action = step.routeStep.action
                direction = step.routeStep.direction
                if action == 1 {
                    column = try narrow8(column &+ element(element(globals[33], 0), direction))
                    row = try narrow8(row &+ element(element(globals[33], 1), direction))
                }
                let next = make("i")
                try initializeRouteStep(next, column, row, 0, direction, 0)
                route.data.append(next)
            }
        }
        member[crew: .column] = column
        member[crew: .row] = row
        member[crew: .direction] = direction
        member[crew: .action] = action
    }
}
