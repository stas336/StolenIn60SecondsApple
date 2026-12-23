import Foundation

@MainActor
enum GameServiceChecks {
    static func run(resources: URL) throws {
        try GameplayCheck.withStorage { _, storage in
            let game = Game(resources: resources, storage: storage)
            try checkSignedSaves()
            try checkBulkReads()
            try checkNumericConversions(game)
            try checkArrayCopy(game)
            try checkHeapRoots(game)
        }
        print("PASS: Binary save encoding, numeric conversions, arraycopy, and heap roots")
    }

    private static func checkSignedSaves() throws {
        var writer = BinaryWriter()
        let signedInt = -1_985_229_329
        writer.byte(0x180)
        writer.short(0x1FEDC)
        writer.int(signedInt)
        let fixture = Data([0x80, 0xFE, 0xDC, 0x89, 0xAB, 0xCD, 0xEF])
        try GameplayCheck.expect(writer.data == fixture, "Binary writes must truncate and write primitive values in big-endian order")

        var reader = BinaryReader(fixture)
        let byte = try reader.byte()
        let short = try reader.short()
        let integer = try reader.int()
        try GameplayCheck.expect(byte == -128 && short == -292 && integer == signedInt,
                                 "Binary reads must sign-extend each primitive value")
        try GameplayCheck.expectFault(.bounds, "Reading a primitive at EOF must throw") {
            try reader.byte()
        }
    }

    private static func checkBulkReads() throws {
        var reader = BinaryReader(Data([0x55, 0x9A, 0xFE]))
        let marker = try reader.byte()
        try GameplayCheck.expectFault(.bounds, "Reading beyond the buffer must throw") {
            try reader.take(3)
        }
        let bytes = try reader.take(2)
        try GameplayCheck.expect(marker == 0x55 && bytes == Data([0x9A, 0xFE]) && reader.remaining == 0,
                                 "A failed read must preserve the read position")
    }

    private static func checkNumericConversions(_ game: Game) throws {
        let minInt = try game.parseInt32(game.string("-2147483648"))
        let maxByte = try game.parseSignedByte(game.string("127"))
        let absMin = game.absolute32(minInt)
        try GameplayCheck.expect(minInt == -2_147_483_648 && maxByte == 127 && absMin == minInt,
                                 "Legacy numeric conversions must use Java's 32-bit Int and signed byte ranges")
        try GameplayCheck.expectFault(.format, "parseInt must reject integers outside the Java range") {
            try game.parseInt32(game.string("2147483648"))
        }
        try GameplayCheck.expectFault(.format, "parseByte must reject values outside the signed byte range") {
            try game.parseSignedByte(game.string("128"))
        }
    }

    private static func checkArrayCopy(_ game: Game) throws {
        let array = game.values([1, 2, 3, 4, 5])
        try game.copyArray(array, from: 0, to: array, at: 1, count: 4)
        let shiftedRight = try game.object(array).data
        try GameplayCheck.expect(shiftedRight == [1, 1, 2, 3, 4], "Overlapping arraycopy must snapshot its source when shifting right")

        try game.copyArray(array, from: 1, to: array, at: 0, count: 4)
        let shiftedLeft = try game.object(array).data
        try GameplayCheck.expect(shiftedLeft == [1, 2, 3, 4, 4], "Overlapping arraycopy must preserve the final element when shifting left")
        try GameplayCheck.expectFault(.bounds, "arraycopy must reject a range beyond the destination") {
            try game.copyArray(array, from: 0, to: array, at: 4, count: 2)
        }
        let afterFailedCopy = try game.object(array).data
        try GameplayCheck.expect(afterFailedCopy == shiftedLeft, "An invalid arraycopy range must leave its destination unchanged")
    }

    private static func checkHeapRoots(_ game: Game) throws {
        try game.boot()
        try game.pause()

        let key = game.string("staff")
        let value = game.string("Antonio")
        let table = game.make("Hashtable")
        try game.setMappedValue(table, value, for: key)
        let root = game.values([table])
        try game.object(value).fields[0] = root
        game.globals.append(root)

        _ = try game.advanceFrame()
        let keyAlias = game.string("staff")
        let lookup = try game.mappedValue(table, for: keyAlias)
        let name = try game.text(lookup)
        try GameplayCheck.expect(lookup == value && name == "Antonio",
                                 "An equal Hashtable key must find the retained value after collection")

        game.globals.removeLast()
        _ = try game.advanceFrame()
        try GameplayCheck.expect(game.isType(key, "String") == 0 && game.isType(value, "String") == 0 && game.isType(table, "Hashtable") == 0,
                                 "Removing the global root must allow collection of the unreachable cycle")
    }
}
