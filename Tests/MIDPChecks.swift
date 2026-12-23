import Foundation

@MainActor
enum MIDPChecks {
    static func run(resources: URL) throws {
        try GameplayCheck.withStorage { _, storage in
            let game = Game(resources: resources, storage: storage)
            try checkSignedStreams(game)
            try checkBulkReads(game)
            try checkNumericConversions(game)
            try checkArrayCopy(game)
            try checkHeapRoots(game)
        }
        print("PASS: MIDP streams, numeric conversions, arraycopy, and heap roots")
    }

    private static func checkSignedStreams(_ game: Game) throws {
        let output = game.make("ByteArrayOutputStream")
        try game.midp("ByteArrayOutputStream", "<init>", "()V", output, [])
        let stream = game.make("DataOutputStream")
        try game.midp("DataOutputStream", "<init>", "(Ljava/io/OutputStream;)V", stream, [output])

        let signedInt = -1_985_229_329
        try game.midp("DataOutputStream", "writeByte", "(I)V", stream, [0x180])
        try game.midp("DataOutputStream", "writeShort", "(I)V", stream, [0x1FEDC])
        try game.midp("DataOutputStream", "writeInt", "(I)V", stream, [signedInt])
        let outputArray = try game.midp("ByteArrayOutputStream", "toByteArray", "()[B", output, [])
        let encoded = try game.binary(outputArray)
        let fixture = Data([0x80, 0xFE, 0xDC, 0x89, 0xAB, 0xCD, 0xEF])
        try GameplayCheck.expect(encoded == fixture, "MIDP writes must truncate and write primitive values in big-endian order")

        let reader = try inputStream(game, bytes: fixture)
        let byte = try game.midp("DataInputStream", "readByte", "()B", reader, [])
        let short = try game.midp("DataInputStream", "readShort", "()S", reader, [])
        let integer = try game.midp("DataInputStream", "readInt", "()I", reader, [])
        try GameplayCheck.expect(byte == -128 && short == -292 && integer == signedInt,
                                 "MIDP reads must sign-extend each primitive value")
        try GameplayCheck.expectFault(.bounds, "Reading a primitive at EOF must throw") {
            try game.midp("DataInputStream", "readByte", "()B", reader, [])
        }
    }

    private static func checkBulkReads(_ game: Game) throws {
        // The modified UTF-8 byte length covers A, NUL, and Ł. The marker after the string is separate.
        let stream = try inputStream(game, bytes: Data([0x00, 0x05, 0x41, 0xC0, 0x80, 0xC5, 0x81, 0x55, 0x39, 0x9A, 0xFE]))
        let string = try game.midp("DataInputStream", "readUTF", "()Ljava/lang/String;", stream, [])
        let decoded = try game.text(string)
        try GameplayCheck.expect(decoded == "A\u{0}Ł", "readUTF must decode the two-byte NUL and respect the encoded length")

        let marker = try game.array(1, "[B")
        try game.midp("DataInputStream", "readFully", "([B)V", stream, [marker])
        let markerBytes = try game.binary(marker)
        try GameplayCheck.expect(markerBytes == Data([0x55]), "readFully must start at the byte after the UTF field")

        let skipped = try game.midp("DataInputStream", "skipBytes", "(I)I", stream, [1])
        let destination = game.bytes(Data([0x11, 0x22, 0x33]))
        let count = try game.midp("DataInputStream", "read", "([B)I", stream, [destination])
        let actual = try game.binary(destination)
        let eof = try game.midp("DataInputStream", "read", "([B)I", stream, [destination])
        try GameplayCheck.expect(skipped == 1 && count == 2 && actual == Data([0x9A, 0xFE, 0x33]) && eof == -1,
                                 "A partial read must preserve the untouched buffer tail and report EOF on the next read")
        try GameplayCheck.expectFault(.bounds, "readFully must reject an incomplete read") {
            try game.midp("DataInputStream", "readFully", "([B)V", stream, [marker])
        }
    }

    private static func checkNumericConversions(_ game: Game) throws {
        let minInt = try game.midp("Integer", "parseInt", "(Ljava/lang/String;)I", nil, [game.string("-2147483648")])
        let maxByte = try game.midp("Byte", "parseByte", "(Ljava/lang/String;)B", nil, [game.string("127")])
        let absMin = try game.midp("Math", "abs", "(I)I", nil, [minInt])
        try GameplayCheck.expect(minInt == -2_147_483_648 && maxByte == 127 && absMin == minInt,
                                 "MIDP numeric conversions must use Java's 32-bit Int and signed byte ranges")
        try GameplayCheck.expectFault(.format, "parseInt must reject integers outside the Java range") {
            try game.midp("Integer", "parseInt", "(Ljava/lang/String;)I", nil, [game.string("2147483648")])
        }
        try GameplayCheck.expectFault(.format, "parseByte must reject values outside the signed byte range") {
            try game.midp("Byte", "parseByte", "(Ljava/lang/String;)B", nil, [game.string("128")])
        }
    }

    private static func checkArrayCopy(_ game: Game) throws {
        let copySignature = "(Ljava/lang/Object;ILjava/lang/Object;II)V"
        let array = game.values([1, 2, 3, 4, 5])
        try game.midp("System", "arraycopy", copySignature, nil, [array, 0, array, 1, 4])
        let shiftedRight = try game.object(array).data
        try GameplayCheck.expect(shiftedRight == [1, 1, 2, 3, 4], "Overlapping arraycopy must snapshot its source when shifting right")

        try game.midp("System", "arraycopy", copySignature, nil, [array, 1, array, 0, 4])
        let shiftedLeft = try game.object(array).data
        try GameplayCheck.expect(shiftedLeft == [1, 2, 3, 4, 4], "Overlapping arraycopy must preserve the final element when shifting left")
        try GameplayCheck.expectFault(.bounds, "arraycopy must reject a range beyond the destination") {
            try game.midp("System", "arraycopy", copySignature, nil, [array, 0, array, 4, 2])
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
        try game.midp("Hashtable", "put", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", table, [key, value])
        let root = game.values([table])
        try game.object(value).fields[0] = root
        game.globals.append(root)

        _ = try game.advanceFrame()
        let keyAlias = game.string("staff")
        let lookup = try game.midp("Hashtable", "get", "(Ljava/lang/Object;)Ljava/lang/Object;", table, [keyAlias])
        let name = try game.text(lookup)
        try GameplayCheck.expect(lookup == value && name == "Antonio",
                                 "An equal Hashtable key must find the retained value after collection")

        game.globals.removeLast()
        _ = try game.advanceFrame()
        try GameplayCheck.expect(game.isType(key, "String") == 0 && game.isType(value, "String") == 0 && game.isType(table, "Hashtable") == 0,
                                 "Removing the global root must allow collection of the unreachable cycle")
    }

    private static func inputStream(_ game: Game, bytes: Data) throws -> Int {
        let source = game.make("ByteArrayInputStream")
        try game.midp("ByteArrayInputStream", "<init>", "([B)V", source, [game.bytes(bytes)])
        let reader = game.make("DataInputStream")
        try game.midp("DataInputStream", "<init>", "(Ljava/io/InputStream;)V", reader, [source])
        return reader
    }
}
