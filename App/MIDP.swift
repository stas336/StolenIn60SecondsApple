import Foundation

extension Game {
    // Bridge only library calls referenced by the supplied game. Virtual
    // canvas methods are resolved to the game's overrides by the generator.
    @discardableResult
    func midp(_ type: String, _ method: String, _ signature: String,
              _ receiver: Int?, _ a: [Int]) throws -> Int {
        let ref = receiver ?? 0
        switch method {
        case "<init>":
            let value = try object(ref)
            switch type {
            case "Integer", "Short": value.number = a[0]
            case "Command": value.number = a[1]
            case "ByteArrayInputStream": value.data = try object(a[0]).data
            case "DataInputStream", "DataOutputStream":
                _ = try object(a[0])
                value.link = a[0]
            default: break
            }
        case "currentTimeMillis": return now
        case "sleep":
            // Capture the original splash screens without blocking UIKit.
            if a[0] == 2000 { splashFrames.append(try snapshot()) }
        case "getAppProperty": return string("1.9.2")
        case "getClass", "getDisplay", "getRuntime", "getDefaultFont": return midlet
        case "getResourceAsStream":
            guard let data = try? resource(a[0]) else { return 0 }
            return bytes(data)
        case "getCommandType", "intValue", "shortValue": return try object(ref).number
        case "byteValue": return try narrow8(object(ref).number)
        case "nextInt": return Int(Int32.random(in: .min ... .max))
        case "freeMemory", "totalMemory": return 32 * 1024 * 1024
        case "min": return min(a[0], a[1])
        case "max": return max(a[0], a[1])
        case "abs": return narrow32(abs(a[0]))
        case "arraycopy":
            let source = try object(a[0]), target = try object(a[2])
            let start = a[1], offset = a[3], count = a[4]
            guard min(start, offset, count) >= 0, start + count <= source.data.count,
                  offset + count <= target.data.count else { throw Fault.bounds }
            let slice = source.data[start..<(start + count)]
            target.data.replaceSubrange(offset..<(offset + count), with: slice)
        case "parseInt", "parseByte":
            let radix = a.count == 2 ? a[1] : 10
            guard (2...36).contains(radix), let n = try Int(text(a[0]), radix: radix),
                  Int32(exactly: n) != nil, method != "parseByte" || Int8(exactly: n) != nil
            else { throw Fault.format }
            return n
        case "equals": return equal(ref, a[0]) ? 1 : 0
        case "valueOf": return string(String(a[0]))
        case "length": return try object(ref).text.utf16.count
        case "toString": return try string(object(ref).text)
        case "append":
            let part: String
            if signature.hasPrefix("(C") { part = character(a[0]) }
            else if signature.hasPrefix("(Z") { part = a[0] == 0 ? "false" : "true" }
            else if signature.hasPrefix("(L") { part = try text(a[0]) }
            else { part = String(a[0]) }
            try object(ref).text.append(part)
            return ref
        case "substring", "charAt", "replace", "indexOf":
            let s = try object(ref).text as NSString
            switch method {
            case "substring": return try string(substring(s, a[0], a[1] - a[0]))
            case "charAt":
                guard (0..<s.length).contains(a[0]) else { throw Fault.bounds }
                return Int(s.character(at: a[0]))
            case "replace": return string(s.replacingOccurrences(of: character(a[0]), with: character(a[1])))
            default:
                let start = a.count == 2 ? max(0, a[1]) : 0
                guard start <= s.length else { return -1 }
                let needle = signature.hasPrefix("(L") ? try text(a[0]) : character(a[0])
                let range = NSRange(location: start, length: s.length - start)
                let index = s.range(of: needle, options: .literal, range: range).location
                return index == NSNotFound ? -1 : index
            }
        case "createImage":
            return a.count == 2 ? try surface(a[0], a[1]) : try png(a[0])
        case "getWidth": return type == "Image" ? try object(ref).width : Self.width
        case "getHeight":
            if type == "Font" { return 16 }
            return type == "Image" ? try object(ref).height : Self.height
        case "charWidth": return 8
        case "substringWidth": return a[2] * 8
        case "getGraphics":
            let id = type == "Image" ? ref : screen
            try resetGraphics(id)
            return id
        case "getGameAction":
            switch a[0] {
            case -1, 50: return 1
            case -2, 56: return 6
            case -3, 52: return 2
            case -4, 54: return 5
            case -5, 53: return 8
            default: return 0
            }
        case "createPlayer":
            _ = try object(a[0])
            let player = make("Player")
            try object(player).link = a[0]
            return player
        case "close", "gc", "setCurrent", "setFullScreenMode", "addCommand", "removeCommand",
             "setCommandListener", "flushGraphics", "notifyPaused", "platformRequest":
            return 0
        default:
            switch type {
            case "Hashtable", "Enumeration", "Vector": return try collection(object(ref), method, a)
            case "RecordStore": return try records(ref, method, a)
            case "Graphics": try draw(ref, method, a)
            case "Player": try audio(ref, method, a)
            case "Thread" where method == "start": break
            case "Connector": throw Fault.offline
            default:
                guard type.hasSuffix("Stream") else { throw Fault.game }
                return try stream(object(ref), method, a)
            }
        }
        return 0
    }

    private func character(_ code: Int) -> String {
        String(decoding: [UInt16(truncatingIfNeeded: code)], as: UTF16.self)
    }

    func substring(_ s: NSString, _ start: Int, _ count: Int) throws -> String {
        guard start >= 0, count >= 0, start + count <= s.length else { throw Fault.bounds }
        return s.substring(with: NSRange(location: start, length: count))
    }

    private func collection(_ value: GameObject, _ method: String, _ a: [Int]) throws -> Int {
        switch method {
        case "size": return value.data.count
        case "isEmpty": return value.data.isEmpty ? 1 : 0
        case "clear", "removeAllElements":
            value.data.removeAll()
            value.keys.removeAll()
        case "addElement": value.data.append(a[0])
        case "elementAt", "removeElementAt":
            guard value.data.indices.contains(a[0]) else { throw Fault.bounds }
            return method == "removeElementAt" ? value.data.remove(at: a[0]) : value.data[a[0]]
        case "elements", "keys":
            return values(method == "keys" ? value.keys : value.data, "Enumeration")
        case "hasMoreElements": return value.cursor < value.data.count ? 1 : 0
        case "nextElement":
            guard value.cursor < value.data.count else { throw Fault.bounds }
            defer { value.cursor += 1 }
            return value.data[value.cursor]
        default:
            let keys = value.type == "Hashtable" ? value.keys : value.data
            guard let i = keys.firstIndex(where: { equal($0, a[0]) }) else {
                if method == "put" {
                    value.keys.append(a[0])
                    value.data.append(a[1])
                }
                return 0
            }
            let old = value.data[i]
            switch method {
            case "contains", "containsKey": return 1
            case "put": value.data[i] = a[1]
            case "remove":
                value.keys.remove(at: i)
                value.data.remove(at: i)
            case "removeElement":
                value.data.remove(at: i)
                return 1
            default: break
            }
            return old
        }
        return 0
    }

    // Keep the original suite keys, record IDs, and signed byte layout.
    private func records(_ ref: Int, _ method: String, _ a: [Int]) throws -> Int {
        if method == "closeRecordStore" { return 0 }
        let name = try ref == 0 ? "rms." + text(a[0]) : object(ref).text
        let existing = storage.dictionary(forKey: name)
        var records = existing ?? [:]
        switch method {
        case "deleteRecordStore":
            storage.removeObject(forKey: name)
            return 0
        case "openRecordStore":
            if existing == nil {
                guard a[1] != 0 else { throw Fault.resource }
                storage.set(records, forKey: name)
            }
            let handle = make("RecordStore")
            try object(handle).text = name
            return handle
        case "getNumRecords": return records.count - (records["next"] == nil ? 0 : 1)
        default: break
        }
        let adding = method == "addRecord"
        let id = adding ? (records["next"] as? Int ?? 1) : a[0]
        let key = String(id)
        if method == "getRecord" {
            guard let data = records[key] as? Data else { throw Fault.resource }
            return bytes(data)
        } else if method == "deleteRecord" {
            records.removeValue(forKey: key)
        } else {
            if adding { records["next"] = id + 1 }
            let i = adding ? 0 : 1
            let data = try binary(a[i]), start = a[i+1], count = a[i+2]
            guard start >= 0, count >= 0, start + count <= data.count else { throw Fault.bounds }
            records[key] = data.subdata(in: start..<(start + count))
        }
        storage.set(records, forKey: name)
        return id
    }

    private func stream(_ wrapper: GameObject, _ method: String, _ a: [Int]) throws -> Int {
        let source = wrapper.link == 0 ? wrapper : try object(wrapper.link)
        func read(_ count: Int) throws -> Int {
            guard source.cursor + count <= source.data.count else { throw Fault.bounds }
            var result = 0
            for _ in 0..<count {
                result = (result << 8) | (source.data[source.cursor] & 255)
                source.cursor += 1
            }
            return result
        }
        switch method {
        case "readByte": return try narrow8(read(1))
        case "readShort": return try narrow16(read(2))
        case "readInt": return try narrow32(read(4))
        case "readUTF":
            let length = try read(2)
            let end = source.cursor + length
            var data: [UInt8] = []
            while source.cursor < end {
                let b = try read(1)
                if b == 0xc0 && source.cursor < end {
                    guard try read(1) == 0x80 else { throw Fault.format }
                    data.append(0)
                } else { data.append(UInt8(b)) }
            }
            guard let result = String(bytes: data, encoding: .utf8) else { throw Fault.format }
            return string(result)
        case "skipBytes":
            let n = min(source.data.count - source.cursor, max(0, a[0]))
            source.cursor += n
            return n
        case "read", "readFully":
            let dest = try object(a[0])
            let n = min(dest.data.count, source.data.count - source.cursor)
            guard method != "readFully" || n == dest.data.count else { throw Fault.bounds }
            dest.data.replaceSubrange(0..<n, with: source.data[source.cursor..<(source.cursor + n)])
            source.cursor += n
            return n == 0 ? -1 : n
        case "toByteArray": return values(source.data, "[B")
        case "write": source.data.append(contentsOf: try object(a[0]).data)
        case "writeByte", "writeShort", "writeInt":
            let n = method == "writeByte" ? 1 : method == "writeShort" ? 2 : 4
            for i in (0..<n).reversed() { source.data.append(narrow8(a[0] >> (8 * i))) }
        default: throw Fault.game
        }
        return 0
    }
}
