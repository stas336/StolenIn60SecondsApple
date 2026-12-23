import Foundation

// Game rules, screens, and the original mission and sprite formats.
extension Game {
    static let fieldCount = 308

    enum Scene: Int {
        case paused = -1
        case startup = 0
        case mission
        case menu
        case office
        case scores
    }

    static let noKey = 999_999
    private var scene: Scene? { Scene(rawValue: globals[97]) }
    var canvas: Int { globals[0] }
    var running: Int { globals[105] }
    var busy: Int { globals[100] }
    var quitting: Int { globals[177] }
    func initializeGame() throws {
        globals[2] = 1
        try initializeCanvasLayout()
        try initializeSceneState()
        try initializeSpriteCatalog()
        try initializeMissionState()
        globals[85] = 0
        globals[86] = 0
        try initializeMenuState()
        try initializeAssetState()
        try initializeCrewCatalog()
    }

    func resume() throws {
        if globals[2] != 0 {
            globals[1] = string(Self.version)
            let newCanvas = make("d")
            try object(newCanvas).fields[307] = 0
            globals[0] = newCanvas
            globals[2] = 0
        }
        guard !isRunning else { return }
        globals[106] = 1
        globals[174] = canvas
        globals[97] = scene == .paused ? globals[98] : Scene.startup.rawValue
        globals[105] = 1
    }

    func pause() throws {
        guard scene != .paused, quitting == 0 else { return }
        if scene == .mission, mission.phase == .live {
            mission.crew.previousIndex = mission.crew.selectedIndex
            mission.crew.selectedIndex = -1
            globals[126] = Self.noKey
        }
        globals[98] = globals[97]
        globals[105] = 0
        globals[97] = Scene.paused.rawValue
        globals[100] = 0
        if globals[107] != 0 { try stopSound(globals[107]) }
    }

    func finish() throws {
        if globals[106] != 0 && mission.phase != .live {
            saveMission()
        }
        globals[98] = globals[97]
        globals[105] = 0
        globals[97] = Scene.paused.rawValue
        if globals[107] != 0 { try stopSound(globals[107]) }
        globals[107] = 0
    }

    func drawCurrentScene(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l1
                if s0 != 0 { pc = 5; continue }
                return
            case 5:
                s0 = globals[97]
                s1 = -1
                if s0 != s1 { pc = 13; continue }
                return
            case 13:
                s0 = globals[96]
                if s0 == 0 { pc = 20; continue }
                return
            case 20:
                s0 = globals[97]
                switch s0 {
                case 0: pc = 524
                case 1: pc = 60
                case 2: pc = 514
                case 3: pc = 532
                case 4: pc = 543
                case 5: pc = 550
                default: pc = 603
                }
                continue
            case 60:
                s0 = l1
                try drawMissionScreen(s0)
                s0 = l1
                try drawOfficeHintIcon(s0)
                s0 = globals[300]
                if s0 == 0 { pc = 603; continue }
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 86; continue }
                s0 = mission.phaseCode
                if s0 == 0 { pc = 93; continue }
                pc = 86; continue
            case 86:
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 603; continue }
                pc = 93; continue
            case 93:
                s0 = globals[303]
                s0 = try object(s0).data.count
                l2 = s0
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 118; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 != 0 { pc = 118; continue }
                s0 = 1
                pc = 119; continue
            case 118:
                s0 = 0
                pc = 119; continue
            case 119:
                s1 = s0
                l3 = s1
                if s0 != 0 { pc = 133; continue }
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 133; continue }
                s0 = 2
                l2 = s0
                pc = 133; continue
            case 133:
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = globals[166]
                s4 = globals[167]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = 0
                l4 = s0
                pc = 148; continue
            case 148:
                s0 = l4
                s1 = l2
                if s0 >= s1 { pc = 337; continue }
                s0 = globals[301]
                s1 = l4
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 197; continue }
                s0 = l1
                s1 = globals[302]
                s2 = globals[290]
                s3 = l4
                s2 = try element(s2, s3)
                s3 = 10
                s2 = narrow32(s2 &- s3)
                s3 = globals[291]
                s4 = l4
                s3 = try element(s3, s4)
                s4 = 10
                s3 = narrow32(s3 &- s4)
                s4 = 20
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = globals[301]
                s1 = l4
                s2 = 0
                try store(s0, s1, narrow8(s2))
                pc = 197; continue
            case 197:
                s0 = l3
                if s0 == 0 { pc = 307; continue }
                s0 = l4
                s1 = 1
                if s0 <= s1 { pc = 307; continue }
                s0 = l1
                s1 = globals[289]
                s2 = l2
                s1 = try element(s1, s2)
                s2 = globals[290]
                s3 = l4
                s2 = try element(s2, s3)
                s3 = globals[291]
                s4 = l4
                s3 = try element(s3, s4)
                s4 = 20
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = globals[289]
                s1 = l2
                s0 = try element(s0, s1)
                s0 = try object(s0).width
                s1 = globals[289]
                s2 = l4
                s1 = try element(s1, s2)
                s1 = try object(s1).width
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l5 = s0
                s0 = globals[289]
                s1 = l2
                s0 = try element(s0, s1)
                s0 = try object(s0).height
                s1 = globals[289]
                s2 = l4
                s1 = try element(s1, s2)
                s1 = try object(s1).height
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l6 = s0
                s0 = l1
                s1 = globals[289]
                s2 = l4
                s1 = try element(s1, s2)
                s2 = globals[290]
                s3 = l4
                s2 = try element(s2, s3)
                s3 = l5
                s2 = narrow32(s2 &+ s3)
                s3 = globals[291]
                s4 = l4
                s3 = try element(s3, s4)
                s4 = l6
                s3 = narrow32(s3 &+ s4)
                s4 = 20
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                pc = 331; continue
            case 307:
                s0 = l1
                s1 = globals[289]
                s2 = l4
                s1 = try element(s1, s2)
                s2 = globals[290]
                s3 = l4
                s2 = try element(s2, s3)
                s3 = globals[291]
                s4 = l4
                s3 = try element(s3, s4)
                s4 = 20
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                pc = 331; continue
            case 331:
                l4 = narrow32(l4 &+ (1))
                pc = 148; continue
            case 337:
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 346; continue }
                pc = 603; continue
            case 346:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 511; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 2
                if s0 != s1 { pc = 511; continue }
                s0 = globals[283]
                s1 = 3
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                l4 = s0
                s0 = globals[283]
                s1 = 3
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                l5 = s0
                s0 = globals[283]
                s1 = 3
                s0 = try element(s0, s1)
                s1 = 1
                s0 = try element(s0, s1)
                l6 = s0
                s0 = globals[283]
                s1 = 3
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                l7 = s0
                s0 = globals[286]
                s0 = try object(s0).data.count
                s1 = 5
                s0 = narrow32(s0 &- s1)
                l2 = s0
                s0 = l1
                s1 = globals[286]
                s2 = l2
                s1 = try element(s1, s2)
                s2 = l4
                s3 = l6
                s4 = l4
                s3 = narrow32(s3 &- s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s2 = narrow32(s2 &+ s3)
                s3 = l5
                s4 = 3
                s3 = narrow32(s3 &- s4)
                s4 = 33
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = l1
                s1 = globals[286]
                s2 = l2
                s3 = 1
                s2 = narrow32(s2 &+ s3)
                s1 = try element(s1, s2)
                s2 = l6
                s3 = 3
                s2 = narrow32(s2 &+ s3)
                s3 = l5
                s4 = l7
                s5 = l5
                s4 = narrow32(s4 &- s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = 6
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = l1
                s1 = globals[286]
                s2 = l2
                s3 = 2
                s2 = narrow32(s2 &+ s3)
                s1 = try element(s1, s2)
                s2 = l4
                s3 = l6
                s4 = l4
                s3 = narrow32(s3 &- s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s2 = narrow32(s2 &+ s3)
                s3 = l7
                s4 = 3
                s3 = narrow32(s3 &+ s4)
                s4 = 17
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = l1
                s1 = globals[286]
                s2 = l2
                s3 = 3
                s2 = narrow32(s2 &+ s3)
                s1 = try element(s1, s2)
                s2 = l4
                s3 = 3
                s2 = narrow32(s2 &- s3)
                s3 = l5
                s4 = l7
                s5 = l5
                s4 = narrow32(s4 &- s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = 10
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                pc = 511; continue
            case 511:
                pc = 603; continue
            case 514:
                s0 = globals[28]
                s1 = l1
                try drawMenu(s0, s1)
                pc = 603; continue
            case 524:
                s0 = l0
                s1 = l1
                try drawSceneBackdrop(s0, s1)
                pc = 603; continue
            case 532:
                s0 = l1
                try drawOffice(s0)
                s0 = l1
                try drawOfficeHintIcon(s0)
                pc = 603; continue
            case 543:
                s0 = l1
                try drawScoreEntry(s0)
                pc = 603; continue
            case 550:
                s0 = l1
                s1 = 192
                s2 = 192
                s3 = 192
                try setColor(s0, red: s1, green: s2, blue: s3)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = l0
                s3 = Self.width
                s4 = l0
                s4 = Self.height
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = globals[172]
                if s0 == 0 { pc = 603; continue }
                s0 = l1
                s1 = globals[172]
                s2 = l0
                s2 = Self.width
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s3 = l0
                s3 = Self.height
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s4 = 3
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                pc = 603; continue
            case 603:
                s0 = globals[97]
                s1 = 5
                if s0 == s1 { pc = 624; continue }
                s0 = l1
                try drawScrollingMessage(s0)
                s0 = l1
                try drawMissionLoading(s0)
                s0 = 20
                try waitForSplash(s0)
                pc = 624; continue
            case 624:
                return
            default: throw Fault.game
            }
        }
    }
    func updateGame(_ canvas: Int, _ previousTime: Int) throws {
        let elapsed = now &- previousTime
        let cycleTime = narrow32(globals[94] &+ elapsed)
        globals[94] = cycleTime > 500 ? 0 : cycleTime

        let nextFrame = narrow8(min(narrow32(12 &* globals[94]) / 500, 11))
        globals[89] = nextFrame
        guard globals[91] != nextFrame else { return }
        globals[91] = nextFrame

        let animationFrame = narrow8(globals[90] &+ 1)
        globals[90] = animationFrame
        if animationFrame >= 12 {
            globals[90] = 0
            let previousCycle = globals[93]
            globals[93] = previousCycle >= 12 ? 1 : narrow8(previousCycle &+ 1)
        }
        let blinkFrame = globals[92]
        globals[92] = blinkFrame >= 24 ? 1 : narrow8(blinkFrame &+ 1)

        switch scene {
        case .startup: try advanceStartup(canvas)
        case .mission:
            try updateHeldMissionKey()
            try updateMission()
        case .office: try updateOffice()
        case .scores: try updateScoreEntry()
        default: break
        }
        try updateScrollingMessage()
        try applySceneTransition()
    }
    func keyDown(_ canvas: Int, _ keyCode: Int) throws {
        guard globals[184] == 0 else { return }
        globals[126] = keyCode
        switch scene {
        case .startup: try handleStartupKey()
        case .mission:
            try handleMissionKey()
            if mission.phaseCode == 0 { try layoutMapControls() }
        case .menu: try handleMenuKey()
        case .office: try handleOfficeKey()
        case .scores: try handleScoreEntryKey()
        default: break
        }
    }
    func keyUp(_ canvas: Int, _ keyCode: Int) throws {
        globals[126] = Self.noKey
    }
}
