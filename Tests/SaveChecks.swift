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
    private static let storeName = "test-records"

    static func run(resources: URL) throws {
        try checkLegacyCampaign(resources)
        try checkRecordStore(resources)
        print("PASS: Legacy campaign Continue and record-store persistence")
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

    private static func checkRecordStore(_ resources: URL) throws {
        try GameplayCheck.withStorage { suite, storage in
            let game = Game(resources: resources, storage: storage)
            try GameplayCheck.expectFault(.resource, "Opening a missing record store without creation") {
                try openStore(game, create: false)
            }
            let store = try openStore(game, create: true)
            let bytes = game.bytes(Data([0x55, 0x80, 0xFF, 0x42]))
            let first = try game.midp("RecordStore", "addRecord", "([BII)I", store, [bytes, 1, 2])
            let second = try game.midp("RecordStore", "addRecord", "([BII)I", store, [bytes, 3, 1])
            try GameplayCheck.expect(first == 1 && second == 2, "RecordStore must assign IDs in sequence")
            try GameplayCheck.expect(try record(game, store: store, id: first) == Data([0x80, 0xFF]),
                                     "RecordStore must persist only the requested slice")

            try GameplayCheck.expectFault(.bounds, "Adding a record with an invalid range") {
                try game.midp("RecordStore", "addRecord", "([BII)I", store, [bytes, 3, 2])
            }
            let third = try game.midp("RecordStore", "addRecord", "([BII)I", store, [bytes, 4, 0])
            try GameplayCheck.expect(third == 3, "A failed add must leave the next record ID available")
            try game.midp("RecordStore", "setRecord", "(I[BII)V", store, [first, bytes, 2, 2])
            try GameplayCheck.expectFault(.bounds, "Overwriting a record with an invalid range") {
                try game.midp("RecordStore", "setRecord", "(I[BII)V", store, [first, bytes, 4, 1])
            }
            try game.midp("RecordStore", "deleteRecord", "(I)V", store, [second])
            try game.midp("RecordStore", "closeRecordStore", "()V", store, [])

            guard let reopenedStorage = UserDefaults(suiteName: suite) else {
                throw GameplayCheck.Failure(description: "Cannot reopen the test record store")
            }
            let reopenedGame = Game(resources: resources, storage: reopenedStorage)
            let reopened = try openStore(reopenedGame, create: false)
            let count = try reopenedGame.midp("RecordStore", "getNumRecords", "()I", reopened, [])
            try GameplayCheck.expect(count == 2, "RecordStore must count only surviving records after reopening")
            try GameplayCheck.expect(try record(reopenedGame, store: reopened, id: first) == Data([0xFF, 0x42]),
                                     "A failed overwrite must preserve the last successful write")
            try GameplayCheck.expect(try record(reopenedGame, store: reopened, id: third).isEmpty,
                                     "RecordStore must retain zero-length records")
            try GameplayCheck.expectFault(.resource, "Reading a deleted record after reopening") {
                try reopenedGame.midp("RecordStore", "getRecord", "(I)[B", reopened, [second])
            }
            let nextBytes = reopenedGame.bytes(Data([0x77]))
            let fourth = try reopenedGame.midp("RecordStore", "addRecord", "([BII)I", reopened, [nextBytes, 0, 1])
            try GameplayCheck.expect(fourth == 4, "Reopening must preserve the next ID without reusing deleted IDs")
        }
    }

    private static func openStore(_ game: Game, create: Bool) throws -> Int {
        try game.midp("RecordStore", "openRecordStore", "(Ljava/lang/String;Z)Ljavax/microedition/rms/RecordStore;",
                      nil, [game.string(storeName), create ? 1 : 0])
    }

    private static func record(_ game: Game, store: Int, id: Int) throws -> Data {
        let bytes = try game.midp("RecordStore", "getRecord", "(I)[B", store, [id])
        return try game.binary(bytes)
    }
}
