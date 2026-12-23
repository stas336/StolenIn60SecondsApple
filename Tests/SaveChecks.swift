import Foundation

@MainActor
enum SaveChecks {
    // Field slots in the translated campaign state.
    private static let difficultySlot = 108
    private static let characterCatalogSlot = 142
    private static let rosterSlot = 143
    private static let missionSlot = 145
    private static let balanceSlot = 149
    private static let attemptsSlot = 163
    private static let optionsSlot = 170
    private static let storeName = "test-records"

    static func run(resources: URL) throws {
        try checkLegacyCampaign(resources)
        try checkIncompleteCampaign(resources)
        try checkLegacyOptions(resources)
        try checkHighScores(resources)
        try checkRecordStore()
        print("PASS: Legacy campaign Continue, incomplete campaign recovery, options, high scores, and record-store persistence")
    }

    private static func checkIncompleteCampaign(_ resources: URL) throws {
        try GameplayCheck.withStorage { _, storage in
            // The payload claims two crew IDs but only contains one.
            storage.set(["1": Data([2, 7, 0x01, 0x23, 0xAB, 0xCD, 2, 3]),
                         "2": Data([1]), "next": 3], forKey: "rms.save1")
            let game = Game(resources: resources, storage: storage)
            try game.boot()
            let slots = [difficultySlot, missionSlot, balanceSlot, attemptsSlot]
            let initial = slots.map { game.globals[$0] }
            game.loadProgress()
            try GameplayCheck.expect(slots.map { game.globals[$0] } == initial,
                                     "An incomplete campaign must leave progress unchanged")
        }
    }

    private static func checkLegacyOptions(_ resources: URL) throws {
        try GameplayCheck.withStorage { _, storage in
            // Older saves can have no next-record metadata.
            let options = [1, 0, 1] + Array(repeating: 0, count: 13)
            storage.set(["1": Data(options.map(UInt8.init))], forKey: "rms.option")
            let game = Game(resources: resources, storage: storage)
            try game.boot()
            game.loadOptions()
            let settings = try game.object(game.globals[optionsSlot])
            try GameplayCheck.expect(settings.data == options, "Expected to restore legacy settings")

            settings.data[1] = 1
            game.saveOptions()
            let records = storage.dictionary(forKey: "rms.option")
            try GameplayCheck.expect(records?["1"] as? Data == Data([1, 1, 1] + Array(repeating: 0, count: 13)),
                                     "The options record format changed")
            try GameplayCheck.expect(records?["next"] == nil, "Saving options added record ID metadata")
        }
    }

    private static func checkLegacyCampaign(_ resources: URL) throws {
        try GameplayCheck.withStorage { _, storage in
            // Written by the saveProgress implementation at 5a0338d for mission 7
            // on difficulty 2, with crew IDs 3 and 0 and one remaining attempt.
            storage.set([
                "1": Data([2, 7, 0x01, 0x23, 0xAB, 0xCD, 2, 3, 0]),
                "2": Data([1]),
                "next": 3,
            ], forKey: "rms.save1")

            let game = Game(resources: resources, storage: storage)
            try game.boot()
            let taps = [25: (40, 610), 45: (240, 165), 65: (40, 610)]
            // Dismiss the notice, open Game, and confirm the default Continue option.
            for frame in 0...100 {
                try autoreleasepool {
                    if let (x, y) = taps[frame] {
                        try game.touch(x: x, y: y, pressed: true)
                        try game.touch(x: x, y: y, pressed: false)
                    }
                    _ = try game.advanceFrame()
                }
            }

            try GameplayCheck.expect(game.globals[difficultySlot] == 2 && game.globals[missionSlot] == 7,
                                     "Continue must restore the legacy difficulty and mission")
            try GameplayCheck.expect(game.globals[balanceSlot] == 0x01_23_AB_CD && game.globals[attemptsSlot] == 1,
                                     "Continue must restore the legacy balance and remaining attempts")
            let roster = try game.object(game.globals[rosterSlot]).data
            let catalog = game.globals[characterCatalogSlot]
            let expectedRoster = try [3, 0].map { try game.element(catalog, $0) }
            try GameplayCheck.expect(roster == expectedRoster, "Continue must restore the legacy crew in saved order")
        }
    }

    private static func checkHighScores(_ resources: URL) throws {
        try GameplayCheck.withStorage { _, storage in
            let game = Game(resources: resources, storage: storage)
            let names = Array(repeating: [1, 2, 3, 0, 0], count: 5)
            let scores = [0x01_23_AB_CD, 100, 50, 5, 0]
            let record = Data(Array(repeating: [UInt8(0), 1, 0, 2, 0, 3, 0, 0, 0, 0], count: 5).flatMap { $0 }
                              + [1, 0x23, 0xAB, 0xCD, 0, 0, 0, 100, 0, 0, 0, 50, 0, 0, 0, 5, 0, 0, 0, 0])
            storage.set(["1": record, "next": 2], forKey: "rms.winner")

            let table = game.loadHighScores()
            let namesHandle = try game.element(table, 0)
            let scoresHandle = try game.element(table, 1)
            let decodedNames = try game.object(namesHandle).data.map { try game.object($0).data }
            let decodedScores = try game.object(scoresHandle).data
            try GameplayCheck.expect(decodedNames == names && decodedScores == scores, "Expected to read legacy high scores")

            game.saveHighScores(namesHandle, scoresHandle)
            let saved = storage.dictionary(forKey: "rms.winner")?["1"] as? Data
            try GameplayCheck.expect(saved == record, "The high-score record bytes changed")
        }
    }

    private static func checkRecordStore() throws {
        try GameplayCheck.withStorage { suite, storage in
            let store = RecordStore(storage: storage, name: storeName)
            try GameplayCheck.expectFault(.resource, "Reading a missing record") { try store.read(1) }
            let first = store.append(Data([0x80, 0xFF]))
            let second = store.append(Data([0x42]))
            let third = store.append(Data())
            try GameplayCheck.expect([first, second, third] == [1, 2, 3], "Record IDs should be assigned in sequence")
            store.write([first: Data([0xFF, 0x42])])
            store.remove(second)

            guard let reopenedStorage = UserDefaults(suiteName: suite) else {
                throw GameplayCheck.Failure(description: "Cannot reopen the test record store")
            }
            let reopened = RecordStore(storage: reopenedStorage, name: storeName)
            try GameplayCheck.expect(reopened.count == 2, "RecordStore must count only surviving records")
            try GameplayCheck.expect(try reopened.read(first) == Data([0xFF, 0x42]), "RecordStore must persist overwrites")
            try GameplayCheck.expect(try reopened.read(third).isEmpty, "RecordStore must retain zero-length records")
            try GameplayCheck.expectFault(.resource, "Reading a deleted record") { try reopened.read(second) }
            try GameplayCheck.expect(reopened.append(Data([0x77])) == 4, "Reopening must preserve the next record ID")
        }
    }
}
