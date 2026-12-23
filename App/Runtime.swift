import Foundation
import CoreGraphics
import AVFoundation

// The legacy int/short/byte operations truncate instead of trapping.
func narrow32(_ x: Int) -> Int { Int(Int32(truncatingIfNeeded: x)) }
func narrow16(_ x: Int) -> Int { Int(Int16(truncatingIfNeeded: x)) }
func narrow8(_ x: Int) -> Int { Int(Int8(truncatingIfNeeded: x)) }
func unsigned16(_ x: Int) -> Int { Int(UInt16(truncatingIfNeeded: x)) }
func divisor(_ x: Int) throws -> Int {
    guard x != 0 else { throw Fault.arithmetic }
    return x
}

enum Fault: Error {
    case arithmetic, game, invalidReference, bounds, resource, format
}

final class GameObject {
    let type: String
    var data: [Int] = []
    var keys: [Int] = []
    var fields: [Int: Int] = [:]
    var text = ""
    var number = 0
    var link = 0
    var cursor = 0
    var routeStep = RouteStep()
    var marked = false
    var player: AVMIDIPlayer?
    var playback = 0
    var context: CGContext?
    var image: CGImage?
    var width: Int { image?.width ?? context?.width ?? 0 }
    var height: Int { image?.height ?? context?.height ?? 0 }

    subscript(map field: MapObjectField) -> Int? {
        get { fields[field.rawValue] }
        set { fields[field.rawValue] = newValue }
    }

    subscript(crew field: CrewField) -> Int? {
        get { fields[field.rawValue] }
        set { fields[field.rawValue] = newValue }
    }

    init(_ type: String) { self.type = type }
    deinit { player?.stop() }
}

@MainActor
final class Game {
    static let version = "1.9.2"
    static let width = 480
    static let height = 640
    static let frameMilliseconds = 60
    static let splashMilliseconds = 2_000
    private static let objectHandleBase = 1 << 48

    let resources: URL
    let storage: UserDefaults
    var globals = [Int](repeating: 0, count: Game.fieldCount)
    var mission = MissionState()
    var configuration: GameConfiguration?
    private(set) var now = 0
    private(set) var screen = 0
    private var missionLayouts: [Int: MissionLayout]?
    private var heap: [Int: GameObject] = [:]
    private var nextHandle = Game.objectHandleBase
    private(set) var splashFrames: [CGImage] = []

    var isRunning: Bool { running != 0 }
    var shouldExit: Bool { quitting != 0 && !isRunning }

    init(resources: URL, storage: UserDefaults) {
        self.resources = resources
        self.storage = storage
    }

    func boot() throws {
        screen = try surface(Self.width, Self.height)
        try initializeGame()
        try resume()
    }

    func touch(x: Int, y: Int, pressed: Bool) throws {
        if pressed {
            try press(canvas, x, y)
        } else {
            try releaseTouch(canvas, x, y)
        }
    }

    func key(_ code: Int, pressed: Bool) throws {
        if pressed {
            try keyDown(canvas, code)
        } else {
            try keyUp(canvas, code)
        }
    }

    func captureSplash() throws { splashFrames.append(try snapshot()) }
    func advanceSplash() { splashFrames.removeFirst() }

    func advanceFrame() throws -> CGImage {
        try tick(at: now + Self.frameMilliseconds)
        return try snapshot()
    }

    private func tick(at time: Int) throws {
        let previous = now
        now = time
        if isRunning && busy == 0 {
            try updateGame(canvas, previous)
            try drawGame(canvas)
        }
        collect()
    }

    func snapshot() throws -> CGImage {
        guard let frame = try object(screen).context?.makeImage() else { throw Fault.resource }
        return frame
    }

    // Handles are outside the 32-bit number range. Only collect between
    // calls into the game, when no generated method holds temporary roots.
    private func collect() {
        var roots = globals + mission.retainedHandles + [screen]
        while let ref = roots.popLast() {
            guard ref >= Self.objectHandleBase, let value = heap[ref], !value.marked else { continue }
            value.marked = true
            roots.append(value.link)
            roots.append(contentsOf: value.fields.values)
            roots.append(contentsOf: value.keys)
            if value.type != "[B" { roots.append(contentsOf: value.data) }
        }
        for id in heap.keys where heap[id]?.marked == false { heap.removeValue(forKey: id) }
        for value in heap.values { value.marked = false }
    }

    func make(_ type: String) -> Int {
        nextHandle += 1
        heap[nextHandle] = GameObject(type)
        return nextHandle
    }

    func object(_ ref: Int) throws -> GameObject {
        guard let value = heap[ref] else { throw Fault.invalidReference }
        return value
    }

    func isType(_ ref: Int, _ type: String) -> Int { heap[ref]?.type == type ? 1 : 0 }

    func values(_ data: [Int], _ type: String = "array") -> Int {
        let ref = make(type)
        heap[ref]?.data = data
        return ref
    }

    func array(_ count: Int, _ type: String = "array") throws -> Int {
        guard (0...16_000_000).contains(count) else { throw Fault.bounds }
        return values(Array(repeating: 0, count: count), type)
    }

    func matrix(_ rows: Int, _ cols: Int, _ type: String) throws -> Int {
        let ref = try array(rows)
        let matrix = try object(ref)
        for i in 0..<rows { matrix.data[i] = try array(cols, type) }
        return ref
    }

    func element(_ ref: Int, _ index: Int) throws -> Int {
        let value = try object(ref)
        guard value.data.indices.contains(index) else { throw Fault.bounds }
        return value.data[index]
    }

    func store(_ ref: Int, _ index: Int, _ item: Int) throws {
        let value = try object(ref)
        guard value.data.indices.contains(index) else { throw Fault.bounds }
        value.data[index] = item
    }

    func string(_ text: String) -> Int {
        let ref = make("String")
        heap[ref]?.text = text
        return ref
    }

    func text(_ ref: Int) throws -> String {
        if ref == 0 { return "null" }
        let value = try object(ref)
        return ["Integer", "Short"].contains(value.type) ? String(value.number) : value.text
    }

    func equal(_ a: Int, _ b: Int) -> Bool {
        if a == b { return true }
        guard let lhs = heap[a], let rhs = heap[b], lhs.type == rhs.type else { return false }
        switch lhs.type {
        case "String": return lhs.text == rhs.text
        case "Integer", "Short": return lhs.number == rhs.number
        default: return false
        }
    }

    func bytes(_ data: Data) -> Int { values(data.map { Int(Int8(bitPattern: $0)) }, "[B") }

    func binary(_ ref: Int) throws -> Data {
        Data(try object(ref).data.map { UInt8(truncatingIfNeeded: $0) })
    }

    func resource(named name: String) throws -> Data {
        let filename = (name as NSString).lastPathComponent
        return try Data(contentsOf: resources.appendingPathComponent(filename))
    }

    func decodeResource<T: Decodable>(_ name: String, as type: T.Type) throws -> T {
        try JSONDecoder().decode(type, from: resource(named: name))
    }

    func missionLayout(for id: Int) throws -> MissionLayout {
        if missionLayouts == nil {
            missionLayouts = try decodeResource("missions.json", as: [Int: MissionLayout].self)
        }
        guard let layout = missionLayouts?[id] else { throw Fault.resource }
        return layout
    }

    func midiPlayer(_ data: Data) throws -> AVMIDIPlayer {
        try AVMIDIPlayer(data: data, soundBankURL: resources.appendingPathComponent("Pocket.sf2"))
    }

    func makeTrack(from stream: Int) throws -> Int {
        _ = try object(stream)
        let track = make("Player")
        try object(track).link = stream
        return track
    }

    func setLoopCount(_ track: Int, count: Int) throws {
        try object(track).number = count
    }

    func startTrack(_ track: Int) throws {
        let value = try object(track)
        if value.player == nil {
            value.player = try? midiPlayer(binary(value.link))
        }
        value.playback += 1
        playTrack(track, generation: value.playback, count: value.number)
    }

    func stopTrack(_ track: Int) throws {
        let value = try object(track)
        value.playback += 1
        value.player?.stop()
    }

    private func playTrack(_ ref: Int, generation: Int, count: Int) {
        guard let value = heap[ref], value.playback == generation, let player = value.player else { return }
        player.currentPosition = 0
        player.play { [weak self] in
            guard count == -1 || count > 1 else { return }
            Task { @MainActor [weak self] in
                self?.playTrack(ref, generation: generation, count: count < 0 ? -1 : count - 1)
            }
        }
    }
}
