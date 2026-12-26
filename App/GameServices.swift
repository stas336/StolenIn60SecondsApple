import Foundation

struct GameResources {
    let directory: URL

    static var bundled: GameResources {
        let bundle = Bundle.main
        let root = bundle.resourceURL ?? bundle.bundleURL
        return GameResources(directory: root.appendingPathComponent("dat", isDirectory: true))
    }

    enum Sprite: String, CaseIterable {
        case abc, pic1, pic2, pic3, pic4, pic5, pic6
        case logo1, logo2, title, halo
        case zero = "0", one = "1", two = "2", three = "3", four = "4"
        case five = "5", six = "6", seven = "7", eight = "8", nine = "9"
        case hash = "p", star = "s", back = "b", alternateSeven = "7a"

        static let sheets: [Sprite] = [.abc, .pic1, .pic2, .pic3, .pic4, .pic5, .pic6]
    }

    // The order matches the sound indices used by the game.
    enum Track: String, CaseIterable {
        case menu, plan, rob, tik, fail, succ, alarm
    }

    func imageURL(_ sprite: Sprite) -> URL {
        directory.appendingPathComponent(sprite.rawValue + ".png")
    }

    func midiURL(_ track: Track) -> URL {
        directory.appendingPathComponent(track.rawValue + ".mid")
    }

    var soundBankURL: URL { directory.appendingPathComponent("Pocket.sf2") }

    func localization() throws -> GameLocalization {
        try decode("localization.en.json")
    }

    func configuration() throws -> GameConfiguration {
        try decode("game-config.json")
    }

    func missions() throws -> [Int: MissionLayout] {
        try decode("missions.json")
    }

    private func decode<T: Decodable>(_ filename: String) throws -> T {
        let data = try Data(contentsOf: directory.appendingPathComponent(filename))
        return try JSONDecoder().decode(T.self, from: data)
    }
}

struct MissionLayout: Decodable {
    struct TileGrid: Decodable {
        let columns: [[Int]]

        init(from decoder: Decoder) throws {
            let rows = try decoder.singleValueContainer().decode([[Int]].self)
            guard let width = rows.first?.count, width > 0,
                  rows.allSatisfy({ $0.count == width }) else { throw Fault.format }
            // The JSON is row-major. The game indexes tiles by column, then row.
            columns = (0..<width).map { column in rows.map { $0[column] } }
        }
    }

    struct Coordinate: Decodable {
        let column: Int
        let row: Int
    }

    struct MapObject: Decodable {
        let kind: Int
        let column: Int
        let row: Int
        let orientation: Int
        let depleted: Bool
        let value: Int
        let contents: Int
    }

    struct ObjectLink: Decodable {
        let object: Coordinate
        let tiles: [Coordinate]
    }

    let tiles: TileGrid
    let objects: [MapObject]
    let objectLinks: [ObjectLink]
    let getaway: Coordinate
    let timeLimit: Int
}

struct GameLocalization: Decodable {
    let glyphAlphabet: String
    let strings: [Int: String]
}

struct GameConfiguration: Decodable {
    let usesSystemFont: Bool
    let adjustLineBreaksAtSpaces: Bool
    let usesHardwareSoftKeys: Bool
    let leftSoftKey: Int
    let rightSoftKey: Int
    let alternateLeftSoftKey: Int
    let alternateRightSoftKey: Int
    let showsWebsiteMenuItems: Bool
    let showsScoreDownloadItem: Bool
    let usesExpandedTouchRegions: Bool
}

enum MessageID: Int {
    case startupNotice = 1
    case mainMenuTitle = 129
    case loading = 130
    case helpPrompt = 135
    case action = 138
    case difficulty = 198
    case gameMenu = 200
    case credits = 202
    case highScores = 203
    case gameWebsite = 204
    case moreGames = 205
    case settingsMenu = 208
    case helpMenu = 209
    case importantNotice = 210
    case exit = 211
    case vowels = 264
}

// The original save keys, signed bytes, and monotonically allocated record IDs
// are shared by existing installations and the current game.
@MainActor
struct RecordStore {
    private let storage: UserDefaults
    private let key: String

    init(storage: UserDefaults, name: String) {
        self.storage = storage
        key = "rms." + name
    }

    private var storedRecords: [String: Any]? { storage.dictionary(forKey: key) }
    var exists: Bool { storedRecords != nil }
    var count: Int {
        guard let records = storedRecords else { return 0 }
        return records.count - (records["next"] == nil ? 0 : 1)
    }

    func createIfNeeded() {
        if !exists { storage.set([String: Any](), forKey: key) }
    }

    func read(_ id: Int) throws -> Data {
        guard let data = storedRecords?[String(id)] as? Data else { throw Fault.resource }
        return data
    }

    func write(_ updates: [Int: Data], advancingNextID: Bool = true) {
        var records = storedRecords ?? [:]
        for (id, data) in updates {
            records[String(id)] = data
        }
        if advancingNextID, let highest = updates.keys.max() {
            records["next"] = max(records["next"] as? Int ?? 1, highest + 1)
        }
        storage.set(records, forKey: key)
    }

    @discardableResult
    func append(_ data: Data) -> Int {
        var records = storedRecords ?? [:]
        let id = records["next"] as? Int ?? 1
        records[String(id)] = data
        records["next"] = id + 1
        storage.set(records, forKey: key)
        return id
    }

    func remove(_ id: Int) {
        var records = storedRecords ?? [:]
        records.removeValue(forKey: String(id))
        storage.set(records, forKey: key)
    }

    func delete() { storage.removeObject(forKey: key) }

    func replaceWithSingleRecord(_ data: Data) {
        storage.set(["1": data, "next": 2], forKey: key)
    }
}

struct BinaryReader {
    private let data: Data
    private var offset = 0

    init(_ data: Data) { self.data = data }

    var remaining: Int { data.count - offset }

    private mutating func nextRange(_ count: Int) throws -> Range<Int> {
        guard count >= 0, count <= remaining else { throw Fault.bounds }
        let start = data.startIndex + offset
        offset += count
        return start..<(start + count)
    }

    mutating func take(_ count: Int) throws -> Data {
        let range = try nextRange(count)
        return data.subdata(in: range)
    }

    private mutating func read(_ size: Int) throws -> Int {
        let range = try nextRange(size)
        return data[range].reduce(0) { ($0 << 8) | Int($1) }
    }

    mutating func byte() throws -> Int { try narrow8(read(1)) }
    mutating func short() throws -> Int { try narrow16(read(2)) }
    mutating func int() throws -> Int { try narrow32(read(4)) }

    mutating func count() throws -> Int {
        let value = try byte()
        guard value >= 0 else { throw Fault.format }
        return value
    }
}

struct BinaryWriter {
    private(set) var data = Data()

    private mutating func write<T: FixedWidthInteger>(_ value: Int, as type: T.Type) {
        let bigEndian = T(truncatingIfNeeded: value).bigEndian
        withUnsafeBytes(of: bigEndian) { data.append(contentsOf: $0) }
    }

    mutating func byte(_ value: Int) { write(value, as: Int8.self) }
    mutating func short(_ value: Int) { write(value, as: Int16.self) }
    mutating func int(_ value: Int) { write(value, as: Int32.self) }
    mutating func bytes(_ values: Data) { data.append(values) }
}

extension Game {
    func copyArray(_ source: Int, from start: Int, to target: Int, at offset: Int, count: Int) throws {
        let source = try object(source)
        let target = try object(target)
        guard min(start, offset, count) >= 0,
              start <= source.data.count, count <= source.data.count - start,
              offset <= target.data.count, count <= target.data.count - offset else { throw Fault.bounds }
        let slice = source.data[start..<(start + count)]
        target.data.replaceSubrange(offset..<(offset + count), with: slice)
    }

    func clearCollection(_ handle: Int) throws {
        let collection = try object(handle)
        collection.data.removeAll()
        collection.keys.removeAll()
    }

    func appendItem(_ handle: Int, _ item: Int) throws {
        try object(handle).data.append(item)
    }

    func containsItem(_ handle: Int, _ item: Int) throws -> Int {
        try object(handle).data.contains { equal($0, item) } ? 1 : 0
    }

    @discardableResult
    func removeItem(_ handle: Int, _ item: Int) throws -> Int {
        let list = try object(handle)
        guard let index = list.data.firstIndex(where: { equal($0, item) }) else { return 0 }
        list.data.remove(at: index)
        return 1
    }

    func removeItem(_ handle: Int, at index: Int) throws {
        let list = try object(handle)
        guard list.data.indices.contains(index) else { throw Fault.bounds }
        list.data.remove(at: index)
    }

    func itemIterator(_ handle: Int) throws -> Int {
        try values(object(handle).data, "Enumeration")
    }

    func keyIterator(_ handle: Int) throws -> Int {
        try values(object(handle).keys, "Enumeration")
    }

    func hasNextItem(_ handle: Int) throws -> Int {
        let iterator = try object(handle)
        return iterator.cursor < iterator.data.count ? 1 : 0
    }

    func nextItem(_ handle: Int) throws -> Int {
        let iterator = try object(handle)
        guard iterator.data.indices.contains(iterator.cursor) else { throw Fault.bounds }
        defer { iterator.cursor += 1 }
        return iterator.data[iterator.cursor]
    }

    func containsKey(_ handle: Int, _ key: Int) throws -> Int {
        try object(handle).keys.contains { equal($0, key) } ? 1 : 0
    }

    func mappedValue(_ handle: Int, for key: Int) throws -> Int {
        let map = try object(handle)
        guard let index = map.keys.firstIndex(where: { equal($0, key) }) else { return 0 }
        return map.data[index]
    }

    @discardableResult
    func setMappedValue(_ handle: Int, _ value: Int, for key: Int) throws -> Int {
        let map = try object(handle)
        if let index = map.keys.firstIndex(where: { equal($0, key) }) {
            let previous = map.data[index]
            map.data[index] = value
            return previous
        }
        map.keys.append(key)
        map.data.append(value)
        return 0
    }

    @discardableResult
    func removeMappedValue(_ handle: Int, for key: Int) throws -> Int {
        let map = try object(handle)
        guard let index = map.keys.firstIndex(where: { equal($0, key) }) else { return 0 }
        map.keys.remove(at: index)
        return map.data.remove(at: index)
    }
}

extension Game {
    func parseInt32(_ handle: Int, radix: Int = 10) throws -> Int {
        guard (2...36).contains(radix), let value = try Int32(text(handle), radix: radix) else {
            throw Fault.format
        }
        return Int(value)
    }

    func parseSignedByte(_ handle: Int) throws -> Int {
        guard let value = try Int8(text(handle)) else { throw Fault.format }
        return Int(value)
    }

    func absolute32(_ value: Int) -> Int { Int(Int32(truncatingIfNeeded: value.magnitude)) }

    private func character(_ code: Int) -> String {
        String(decoding: [UInt16(truncatingIfNeeded: code)], as: UTF16.self)
    }

    func substring(_ text: NSString, _ start: Int, _ count: Int) throws -> String {
        guard start >= 0, count >= 0, start <= text.length, count <= text.length - start else {
            throw Fault.bounds
        }
        return text.substring(with: NSRange(location: start, length: count))
    }

    func sliceText(_ handle: Int, from start: Int, to end: Int) throws -> Int {
        guard end >= start, start >= 0 else { throw Fault.bounds }
        return try string(substring(object(handle).text as NSString, start, end - start))
    }

    func characterCode(_ handle: Int, at index: Int) throws -> Int {
        let text = try object(handle).text as NSString
        guard (0..<text.length).contains(index) else { throw Fault.bounds }
        return Int(text.character(at: index))
    }

    func textIndex(_ handle: Int, ofCharacter code: Int, from start: Int = 0) throws -> Int {
        let text = try object(handle).text as NSString
        let start = max(0, start)
        guard start <= text.length else { return -1 }
        let range = NSRange(location: start, length: text.length - start)
        let index = text.range(of: character(code), options: .literal, range: range).location
        return index == NSNotFound ? -1 : index
    }

    @discardableResult
    private func appendText(_ handle: Int, _ text: String) throws -> Int {
        try object(handle).text.append(text)
        return handle
    }

    @discardableResult
    func appendText(_ handle: Int, from part: Int) throws -> Int {
        try appendText(handle, text(part))
    }

    @discardableResult
    func appendText(_ handle: Int, character code: Int) throws -> Int {
        try appendText(handle, character(code))
    }

    @discardableResult
    func appendText(_ handle: Int, number: Int) throws -> Int {
        try appendText(handle, String(number))
    }

    @discardableResult
    func appendText(_ handle: Int, boolean: Bool) throws -> Int {
        try appendText(handle, String(boolean))
    }
}

extension Game {
    static let characterWidth = 8
    static let fontHeight = 16
    static let reportedMemoryBytes = 32 * 1024 * 1024

    func recordSplashDelay(_ milliseconds: Int) throws {
        // Queue splash frames for UIKit without blocking the main thread.
        if milliseconds == Self.splashMilliseconds { try captureSplash() }
    }
}
