import Foundation

extension Game {
    func loadGameAssets(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var l5 = 0
        var l6 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = 0
                globals[139] = s0
                loadOptions()
                s0 = globals[170]
                s1 = 0
                s0 = try element(s0, s1)
                globals[86] = s0
                s0 = globals[170]
                s1 = 1
                s0 = try element(s0, s1)
                globals[85] = s0
                s0 = 1
                l1 = s0
                pc = 25; continue
            case 25:
                s0 = l1
                s1 = 2
                if s0 > s1 { pc = 59; continue }
                s0 = globals[95]
                if s0 != 0 { pc = 43; continue }
                s0 = l1
                s0 = hasSaveRecords(s0)
                if s0 == 0 { pc = 47; continue }
                pc = 43; continue
            case 43:
                s0 = 1
                pc = 48; continue
            case 47:
                s0 = 0
                pc = 48; continue
            case 48:
                globals[95] = s0
                s0 = l1
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l1 = s0
                pc = 25; continue
            case 59:
                s0 = globals[88]
                if s0 == 0 { pc = 70; continue }
                s0 = l0
                s1 = l0
                pc = 70; continue
            case 70:
                try loadGameSounds()
                s0 = l0
                s1 = s0
                globals[215] = s1
                globals[19] = s0
                s0 = 0
                l1 = s0
                pc = 83; continue
            case 83:
                s0 = l1
                s1 = 5
                if s0 >= s1 { pc = 109; continue }
                s0 = globals[142]
                s1 = l1
                s2 = make("h")
                s3 = s2
                s4 = l1
                try initializeCrewMember(s3, s4)
                try store(s0, s1, s2)
                s0 = l1
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l1 = s0
                pc = 83; continue
            case 109:
                globals[300] = configuration?.usesExpandedTouchRegions == true ? 1 : 0
                s0 = globals[300]
                if s0 == 0 { pc = 789; continue }
                s0 = globals[304]
                s0 = try object(s0).data.count
                l1 = s0
                s0 = globals[306]
                s0 = try object(s0).data.count
                l2 = s0
                s0 = l1
                s1 = 5
                s0 = narrow32(s0 &+ s1)
                s0 = try array(s0, "array")
                globals[286] = s0
                s0 = 1
                s0 = try array(s0, "array")
                globals[287] = s0
                s0 = l2
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = try array(s0, "array")
                globals[288] = s0
                s0 = l1
                s0 = try array(s0, "array")
                globals[292] = s0
                s0 = l1
                s0 = try array(s0, "array")
                globals[293] = s0
                s0 = 1
                s0 = try array(s0, "array")
                globals[294] = s0
                s0 = 1
                s0 = try array(s0, "array")
                globals[295] = s0
                s0 = l2
                s0 = try array(s0, "array")
                globals[296] = s0
                s0 = l2
                s0 = try array(s0, "array")
                globals[297] = s0
                s0 = l1
                s0 = try array(s0, "array")
                globals[301] = s0
                pc = 207; continue
            case 207:
                s0 = 0
                l3 = s0
                pc = 209; continue
            case 209:
                s0 = l3
                s1 = l1
                if s0 >= s1 { pc = 292; continue }
                s0 = make("StringBuffer")
                s1 = s0
                s1 = string("")
                s0 = try appendText(s0, from: s1)
                s1 = globals[304]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 48
                s1 = narrow32(s1 &- s2)
                s0 = try appendText(s0, number: s1)
                s0 = try string(object(s0).text)
                l4 = s0
                s0 = globals[304]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 35
                if s0 != s1 { pc = 261; continue }
                s0 = string("p")
                l4 = s0
                pc = 276; continue
            case 261:
                s0 = globals[304]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 42
                if s0 != s1 { pc = 276; continue }
                s0 = string("s")
                l4 = s0
                pc = 276; continue
            case 276:
                s0 = globals[286]
                s1 = l3
                s2 = l4
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                l3 = narrow32(l3 &+ (1))
                pc = 209; continue
            case 292:
                s0 = globals[286]
                s1 = l1
                s2 = string("2")
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                s0 = globals[286]
                s1 = l1
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = string("6")
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                s0 = globals[286]
                s1 = l1
                s2 = 2
                s1 = narrow32(s1 &+ s2)
                s2 = string("8")
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                s0 = globals[286]
                s1 = l1
                s2 = 3
                s1 = narrow32(s1 &+ s2)
                s2 = string("4")
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                s0 = globals[286]
                s1 = l1
                s2 = 4
                s1 = narrow32(s1 &+ s2)
                s2 = string("b")
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                s0 = globals[287]
                s1 = 0
                s2 = string("7a")
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                s0 = string("halo")
                s0 = try loadSprite(s0)
                globals[302] = s0
                s0 = globals[288]
                s1 = 0
                s2 = globals[286]
                s3 = 0
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[288]
                s1 = 1
                s2 = globals[286]
                s3 = 1
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[288]
                s1 = 2
                s2 = globals[286]
                s3 = l1
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[288]
                s1 = 3
                s2 = globals[286]
                s3 = l1
                s4 = 3
                s3 = narrow32(s3 &+ s4)
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[288]
                s1 = 4
                s2 = globals[286]
                s3 = l1
                s4 = 1
                s3 = narrow32(s3 &+ s4)
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[288]
                s1 = 5
                s2 = globals[286]
                s3 = l1
                s4 = 2
                s3 = narrow32(s3 &+ s4)
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[288]
                s1 = 6
                s2 = globals[286]
                s3 = l1
                s4 = 4
                s3 = narrow32(s3 &+ s4)
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                pc = 454; continue
            case 454:
                pc = 458; continue
            case 457:
                pc = 458; continue
            case 458:
                s0 = globals[286]
                s1 = 0
                s0 = try element(s0, s1)
                s0 = try object(s0).width
                globals[298] = s0
                s0 = globals[286]
                s1 = 0
                s0 = try element(s0, s1)
                s0 = try object(s0).height
                globals[299] = s0
                s0 = 0
                l3 = s0
                s0 = globals[299]
                s1 = l1
                s0 = narrow32(s0 &* s1)
                s1 = globals[167]
                s2 = globals[251]
                s3 = 9
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                s2 = 20
                s1 = narrow32(s1 &- s2)
                if s0 >= s1 { pc = 577; continue }
                s0 = globals[167]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 20
                s0 = narrow32(s0 &- s1)
                s1 = globals[299]
                s2 = l1
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = l1
                s0 = narrow32(s0 / (try divisor(s1)))
                l3 = s0
                s0 = 0
                l4 = s0
                pc = 532; continue
            case 532:
                s0 = l4
                s1 = l1
                if s0 >= s1 { pc = 574; continue }
                s0 = globals[292]
                s1 = l4
                s2 = globals[166]
                s3 = globals[298]
                s2 = narrow32(s2 &- s3)
                try store(s0, s1, s2)
                s0 = globals[293]
                s1 = l4
                s2 = 10
                s3 = l3
                s4 = globals[299]
                s3 = narrow32(s3 &+ s4)
                s4 = l4
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                l4 = narrow32(l4 &+ (1))
                pc = 532; continue
            case 574:
                pc = 720; continue
            case 577:
                s0 = globals[167]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 20
                s0 = narrow32(s0 &- s1)
                s1 = globals[299]
                s0 = narrow32(s0 / (try divisor(s1)))
                l4 = s0
                s0 = globals[167]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 20
                s0 = narrow32(s0 &- s1)
                s1 = globals[299]
                s2 = l4
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = l4
                s0 = narrow32(s0 / (try divisor(s1)))
                l3 = s0
                s0 = l1
                s1 = l4
                s0 = narrow32(s0 &- s1)
                l5 = s0
                s0 = 0
                l6 = s0
                pc = 633; continue
            case 633:
                s0 = l5
                s1 = l1
                if s0 >= s1 { pc = 678; continue }
                s0 = globals[292]
                s1 = l5
                s2 = globals[166]
                s3 = globals[298]
                s2 = narrow32(s2 &- s3)
                try store(s0, s1, s2)
                s0 = globals[293]
                s1 = l5
                s2 = 10
                s3 = l3
                s4 = globals[299]
                s3 = narrow32(s3 &+ s4)
                s4 = l6
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                l5 = narrow32(l5 &+ (1))
                l6 = narrow32(l6 &+ (1))
                pc = 633; continue
            case 678:
                s0 = 0
                l5 = s0
                pc = 681; continue
            case 681:
                s0 = l5
                s1 = l1
                s2 = l4
                s1 = narrow32(s1 &- s2)
                if s0 >= s1 { pc = 720; continue }
                s0 = globals[292]
                s1 = l5
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[293]
                s1 = l5
                s2 = 10
                s3 = l3
                s4 = globals[299]
                s3 = narrow32(s3 &+ s4)
                s4 = l5
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                l5 = narrow32(l5 &+ (1))
                pc = 681; continue
            case 720:
                s0 = globals[294]
                s1 = 0
                s2 = globals[292]
                s3 = l1
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[295]
                s1 = 0
                s2 = globals[293]
                s3 = l1
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = 0
                l4 = s0
                pc = 747; continue
            case 747:
                s0 = l4
                s1 = l2
                if s0 >= s1 { pc = 789; continue }
                s0 = globals[296]
                s1 = l4
                s2 = globals[166]
                s3 = globals[298]
                s2 = narrow32(s2 &- s3)
                try store(s0, s1, s2)
                s0 = globals[297]
                s1 = l4
                s2 = 10
                s3 = l3
                s4 = globals[299]
                s3 = narrow32(s3 &+ s4)
                s4 = l4
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                l4 = narrow32(l4 &+ (1))
                pc = 747; continue
            case 789:
                try updateOfficeHint()
                return
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 207 && pc < 454 { pc = 457; continue }
                throw error
            }
        }
    }

    func loadGameSounds() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        s0 = make("c")
        s1 = s0
        s2 = 8
        s2 = try array(s2, "array")
        s3 = s2
        s4 = 0
        s5 = string("/dat/menu")
        try store(s3, s4, s5)
        s3 = s2
        s4 = 1
        s5 = string("/dat/plan")
        try store(s3, s4, s5)
        s3 = s2
        s4 = 2
        s5 = string("/dat/rob")
        try store(s3, s4, s5)
        s3 = s2
        s4 = 3
        s5 = string("/dat/tik")
        try store(s3, s4, s5)
        s3 = s2
        s4 = 4
        s5 = string("/dat/fail")
        try store(s3, s4, s5)
        s3 = s2
        s4 = 5
        s5 = string("/dat/succ")
        try store(s3, s4, s5)
        s3 = s2
        s4 = 6
        s5 = string("/dat/alarm")
        try store(s3, s4, s5)
        s3 = s2
        s4 = 7
        s5 = string("/dat/prison")
        try store(s3, s4, s5)
        try initializeSoundBank(s1, s2)
        globals[107] = s0
        s0 = 4
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = 0
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = 4
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = 5
        try store(s1, s2, s3)
        s1 = 3
        s2 = 3
        try store(s0, s1, s2)
        return
    }

    func waitForSplash(_ milliseconds: Int) throws {
        if milliseconds == Self.splashMilliseconds { try? captureSplash() }
    }

    func loadSceneSprites(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 1
                globals[96] = s0
                s0 = l0
                switch s0 {
                case 0: pc = 32
                case 1: pc = 95
                case 2: pc = 150
                default: pc = 202
                }
                continue
            case 32:
                s0 = globals[243]
                s1 = 4
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 202; continue }
                s0 = globals[243]
                s1 = 2
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[243]
                s1 = 3
                s2 = 0
                try store(s0, s1, s2)
                s0 = 100
                try waitForSplash(s0)
                s0 = 4
                try loadSpriteSheet(s0)
                s0 = 500
                try waitForSplash(s0)
                s0 = 5
                try loadSpriteSheet(s0)
                s0 = 500
                try waitForSplash(s0)
                s0 = 6
                try loadSpriteSheet(s0)
                s0 = 500
                try waitForSplash(s0)
                pc = 202; continue
            case 95:
                s0 = globals[243]
                s1 = 3
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 202; continue }
                s0 = globals[243]
                s1 = 2
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[243]
                s1 = 4
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[243]
                s1 = 5
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[243]
                s1 = 6
                s2 = 0
                try store(s0, s1, s2)
                s0 = 50
                try waitForSplash(s0)
                s0 = 3
                try loadSpriteSheet(s0)
                s0 = 50
                try waitForSplash(s0)
                pc = 202; continue
            case 150:
                s0 = globals[243]
                s1 = 2
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 202; continue }
                s0 = globals[243]
                s1 = 3
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[243]
                s1 = 4
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[243]
                s1 = 5
                s2 = 0
                try store(s0, s1, s2)
                s0 = globals[243]
                s1 = 6
                s2 = 0
                try store(s0, s1, s2)
                s0 = 50
                try waitForSplash(s0)
                s0 = 2
                try loadSpriteSheet(s0)
                s0 = 50
                try waitForSplash(s0)
                pc = 202; continue
            case 202:
                s0 = 0
                globals[96] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func advanceStartup(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = globals[165]
                switch s0 {
                case 1: pc = 120
                case 2, 3, 4, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25: pc = 577
                case 6, 8: pc = 201
                case 10: pc = 222
                case 12, 14, 16: pc = 243
                case 18: pc = 253
                case 20: pc = 282
                case 22: pc = 548
                case 24: pc = 564
                case 26: pc = 574
                default: pc = 577
                }
                continue
            case 120:
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                s0 = l0
                s1 = string("prov")
                s2 = 0
                s3 = 16777215
                s4 = 2000
                s5 = 1
                try showSplash(s0, s1, s2, s3, s4, s5)
                s0 = l0
                s1 = string("prov2")
                s2 = 0
                s3 = 16777215
                s4 = 2000
                s5 = 1
                try showSplash(s0, s1, s2, s3, s4, s5)
                s0 = l0
                s1 = string("logo1")
                s2 = 0
                s3 = 16777215
                s4 = 2000
                s5 = 1
                try showSplash(s0, s1, s2, s3, s4, s5)
                s0 = l0
                s1 = string("logo2")
                s2 = string("title")
                s3 = 16777215
                s4 = 2000
                s5 = 1
                try showSplash(s0, s1, s2, s3, s4, s5)
                s0 = 6
                globals[165] = s0
                s0 = 1
                globals[93] = s0
                return
            case 201:
                s0 = globals[165]
                s1 = 6
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                try loadSpriteSheet(s0)
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 222:
                s0 = globals[165]
                s1 = 6
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                try loadSpriteSheet(s0)
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 243:
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 253:
                try loadLocalization()
                pc = 272; continue
            case 272:
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 282:
                s0 = globals[243]
                s1 = 2
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 316; continue }
                s0 = globals[166]
                s1 = 176
                if s0 <= s1 { pc = 316; continue }
                s0 = globals[251]
                s1 = 7
                s0 = try element(s0, s1)
                s1 = 2
                s2 = globals[243]
                s3 = 2
                s2 = try element(s2, s3)
                s2 = try object(s2).width
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                pc = 316; continue
            case 316:
                s0 = globals[167]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                globals[18] = s0
                s0 = globals[166]
                s1 = globals[251]
                s2 = 7
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                globals[140] = s0
                s0 = globals[251]
                s1 = 28
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                s1 = globals[167]
                s2 = globals[251]
                s3 = 28
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                s2 = globals[251]
                s3 = 7
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[141] = s0
                s0 = globals[167]
                s1 = 120
                if s0 >= s1 { pc = 400; continue }
                s0 = globals[141]
                s1 = 10
                s0 = narrow32(s0 &+ s1)
                globals[141] = s0
                pc = 400; continue
            case 400:
                s0 = 0
                l1 = s0
                pc = 402; continue
            case 402:
                s0 = l1
                s1 = globals[249]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 442; continue }
                s0 = globals[249]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = globals[140]
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                s0 = globals[249]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 1
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = globals[141]
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                l1 = narrow32(l1 &+ (1))
                pc = 402; continue
            case 442:
                s0 = 0
                l1 = s0
                pc = 444; continue
            case 444:
                s0 = l1
                s1 = globals[250]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 486; continue }
                s0 = globals[250]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = globals[140]
                s2 = narrow32(s2 &+ s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                s0 = globals[250]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 1
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = globals[141]
                s2 = narrow32(s2 &+ s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                l1 = narrow32(l1 &+ (1))
                pc = 444; continue
            case 486:
                s0 = 0
                globals[139] = s0
                s0 = globals[249]
                s1 = globals[139]
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                globals[137] = s0
                s0 = globals[249]
                s1 = globals[139]
                s0 = try element(s0, s1)
                s1 = 1
                s0 = try element(s0, s1)
                globals[138] = s0
                s0 = globals[16]
                s1 = globals[17]
                s0 = try surface(s0, s1)
                globals[27] = s0
                s0 = globals[27]
                s0 = try graphics(for: s0)
                globals[28] = s0
                try centerMapGrid()
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 548:
                s0 = globals[174]
                try loadGameAssets(s0)
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 564:
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 574:
                try showStartupNotice()
                pc = 577; continue
            case 577:
                return
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                throw error
            }
        }
    }

    func handleStartupKey() throws {
        guard globals[126] != Self.noKey else { return }
        globals[126] = Self.noKey
        if globals[165] == 2 || globals[165] == 5 {
            globals[165] += 1
        }
    }

    func drawSplash(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0).fields[178] ?? 0
                if s0 == 0 { pc = 118; continue }
                s0 = l1
                s1 = l0
                s1 = try object(s1).fields[180] ?? 0
                try setColor(s0, rgb: s1)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = globals[166]
                s4 = globals[167]
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s0 = try object(s0).fields[181] ?? 0
                if s0 == 0 { pc = 72; continue }
                s0 = l1
                s1 = l0
                s1 = try object(s1).fields[178] ?? 0
                s2 = globals[166]
                s3 = l0
                s3 = try object(s3).fields[178] ?? 0
                s3 = try object(s3).width
                s2 = narrow32(s2 &- s3)
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s3 = globals[167]
                s4 = l0
                s4 = try object(s4).fields[178] ?? 0
                s4 = try object(s4).height
                s3 = narrow32(s3 &- s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s4 = 0
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                pc = 96; continue
            case 72:
                s0 = l1
                s1 = l0
                s1 = try object(s1).fields[178] ?? 0
                s2 = globals[166]
                s3 = l0
                s3 = try object(s3).fields[178] ?? 0
                s3 = try object(s3).width
                s2 = narrow32(s2 &- s3)
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s3 = 0
                s4 = 20
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                pc = 96; continue
            case 96:
                s0 = l0
                s0 = try object(s0).fields[179] ?? 0
                if s0 == 0 { pc = 169; continue }
                s0 = l1
                s1 = l0
                s1 = try object(s1).fields[179] ?? 0
                s2 = globals[166]
                s3 = 0
                s4 = 24
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                return
            case 118:
                s0 = l1
                s1 = 192
                s2 = 192
                s3 = 192
                try setColor(s0, red: s1, green: s2, blue: s3)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = globals[166]
                s4 = globals[167]
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s0 = try object(s0).fields[179] ?? 0
                if s0 == 0 { pc = 169; continue }
                s0 = l1
                s1 = l0
                s1 = try object(s1).fields[179] ?? 0
                s2 = globals[166]
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s3 = globals[167]
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s4 = 3
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                pc = 169; continue
            case 169:
                return
            default: throw Fault.game
            }
        }
    }

    func showSplash(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = l1
                if s0 == 0 { pc = 12; continue }
                s0 = l0
                s1 = l1
                s1 = try loadSprite(s1)
                try object(s0).fields[178] = s1
                pc = 12; continue
            case 12:
                pc = 16; continue
            case 15:
                pc = 16; continue
            case 16:
                s0 = l2
                if s0 == 0 { pc = 28; continue }
                s0 = l0
                s1 = l2
                s1 = try loadSprite(s1)
                try object(s0).fields[179] = s1
                pc = 28; continue
            case 28:
                pc = 32; continue
            case 31:
                pc = 32; continue
            case 32:
                s0 = l0
                s0 = try object(s0).fields[178] ?? 0
                if s0 != 0 { pc = 47; continue }
                s0 = l0
                s0 = try object(s0).fields[179] ?? 0
                if s0 != 0 { pc = 47; continue }
                return
            case 47:
                s0 = l0
                s1 = l5
                try object(s0).fields[181] = s1
                s0 = l0
                s1 = l3
                try object(s0).fields[180] = s1
                s0 = l0
                try drawGame(s0)
                s0 = l4
                try waitForSplash(s0)
                s0 = l0
                s1 = 0
                try object(s0).fields[178] = s1
                s0 = l0
                s1 = 0
                try object(s0).fields[179] = s1
                return
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 0 && pc < 12 { pc = 15; continue }
                if pc >= 16 && pc < 28 { pc = 31; continue }
                throw error
            }
        }
    }

    func initializeSceneState() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        s0 = -2
        globals[97] = s0
        s0 = -1
        globals[98] = s0
        s0 = 1
        globals[109] = s0
        s0 = 1
        globals[110] = s0
        s0 = 999999
        globals[126] = s0
        s0 = 999999
        globals[127] = s0
        s0 = make("Vector")
        s1 = s0
        globals[129] = s0
        s0 = 0
        globals[132] = s0
        s0 = 9
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([2, 7, 4, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([8, 1, 1, 5], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([2, 0, 8, 2], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([2, 5, 8, 4], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([2, 6, 3, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([3, 6, 1, 6], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([4, 6, 5, 7], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([0, 7, 6, 7], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([8, 1, 8, 2], "[B")
        try store(s1, s2, s3)
        globals[133] = s0
        s0 = 4
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([6, 3, 3, 3], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([7, 4, 4, 4], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([5, 4, 5, 5], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([6, 0, 6, 6], "[B")
        try store(s1, s2, s3)
        globals[134] = s0
        s0 = globals[135]
        globals[137] = s0
        s0 = globals[136]
        globals[138] = s0
        s0 = 5
        s0 = try array(s0, "array")
        globals[142] = s0
        s0 = make("Vector")
        s1 = s0
        globals[143] = s0
        s0 = make("Vector")
        s1 = s0
        globals[144] = s0
        s0 = -1
        globals[145] = s0
        s0 = 12
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([50, 10, 0, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([120, 15, 1, 6], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([7000, 11, 2, 11], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([3000, 1, 3, 9], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([1500, 8, 4, 7], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([12000, 22, 5, 12], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([200, 2, 6, 8], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([4000, 5, 7, 10], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([30000, 9, 8, 10], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([2000, 10, 9, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([9000, 20, 10, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([500, 1, 11, 13], "array")
        try store(s1, s2, s3)
        globals[146] = s0
        s0 = globals[146]
        s0 = try object(s0).data.count
        s1 = 6
        s0 = narrow32(s0 / (try divisor(s1)))
        globals[147] = s0
        s0 = 6
        s1 = globals[147]
        s0 = try matrix(s0, s1, "[B")
        globals[148] = s0
        s0 = 4000
        globals[149] = s0
        s0 = 4000
        globals[150] = s0
        s0 = 3
        globals[163] = s0
        s0 = 3
        s0 = try array(s0, "[B")
        globals[164] = s0
        s0 = 0
        globals[165] = s0
        s0 = 0
        globals[168] = s0
        s0 = values([0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "array")
        globals[170] = s0
        s0 = 0
        globals[177] = s0
        s0 = 0
        globals[184] = s0
        return
    }

    func initializeAssetState() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        s0 = 14
        globals[234] = s0
        s0 = 18
        globals[235] = s0
        s0 = make("Random")
        s1 = s0
        globals[236] = s0
        s0 = 7
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = string("abc")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = string("pic1")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = string("pic2")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = string("pic3")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = string("pic4")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = string("pic5")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = string("pic6")
        try store(s1, s2, s3)
        globals[237] = s0
        s0 = 24
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([64, 11, 116, 106, 54, 25, 64, 93, 46, 41, 54, 77], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([49, 0, 77, 15, 49, 112, 77, 127, 56, 15, 70, 112, 48, 26, 56, 42, 70, 25, 78, 42], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([49, 0, 77, 15, 49, 112, 77, 127, 56, 15, 70, 112, 43, 15, 82, 112, 37, 26, 43, 44, 82, 26, 92, 44], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([55, 8, 113, 118, 17, 38, 55, 78, 28, 38, 41, 78], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([34, 13, 49, 113, 31, 23, 34, 105], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([27, 0, 100, 127, 40, 0, 87, 127], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([4, 22, 30, 56, 20, 100, 30, 111, 13, 36, 30, 44, 20, 73, 30, 85, 30, 0, 48, 127], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([27, 0, 100, 127, 40, 47, 88, 94, 65, 68, 79, 79, 50, 54, 71, 55, 51, 70, 54, 77], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([43, 1, 111, 125, 1, 27, 43, 76, 13, 27, 25, 76, 83, 22, 94, 97, 56, 93, 66, 102], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([12, 11, 113, 116, 35, 32, 91, 92, 12, 45, 35, 82, 45, 92, 85, 116, 43, 11, 84, 32, 91, 44, 113, 83], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([42, 32, 81, 86, 34, 99, 89, 124, 57, 50, 64, 61, 51, 86, 73, 99], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([32, 10, 48, 118, 4, 47, 18, 81, 18, 16, 33, 110], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([11, 0, 48, 127, 24, 18, 48, 109], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([9, 1, 49, 126, 4, 22, 9, 37, 4, 91, 9, 104], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([11, 16, 29, 109, 11, 0, 48, 127], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([43, 6, 104, 120, 82, 6, 104, 120, 43, 105, 82, 120, 43, 6, 82, 22], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 16
        s3 = values([29, 28, 99, 100, 29, 94, 35, 100, 29, 28, 35, 34, 93, 28, 99, 34, 93, 94, 99, 100], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 17
        s3 = values([40, 21, 90, 37, 90, 37, 106, 85, 40, 85, 90, 100, 26, 37, 40, 85], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 18
        s3 = values([28, 34, 102, 82, 11, 73, 28, 82, 11, 34, 28, 43, 48, 34, 82, 82, 102, 44, 118, 73], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 19
        s3 = values([27, 0, 100, 127], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 20
        s3 = values([0, 25, 37, 25, 52, 8, 118, 119, 118, 77, 126, 100, 62, 0, 105, 8, 62, 119, 105, 127, 37, 25, 37, 102, 0, 8, 52, 8, 0, 102, 37, 102, 0, 119, 52, 119, 118, 27, 126, 52], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 21
        s3 = values([32, 32, 99, 87, 48, 50, 82, 60, 49, 73, 49, 87, 66, 73, 66, 87, 81, 73, 81, 87], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 22
        s3 = values([12, 11, 113, 116, 35, 32, 91, 92], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 23
        s3 = values([24, 24, 101, 101], "array")
        try store(s1, s2, s3)
        globals[239] = s0
        globals[242] = values([])
        s0 = -1
        globals[247] = s0
        s0 = 1
        globals[248] = s0
        return
    }

    func initializeSpriteCatalog() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        s0 = 9
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([150, 216, 242], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([270, 20, 243], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([34, 132, 250], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([168, 88, 244], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([146, 146, 245], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([256, 92, 246], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([292, 150, 247], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([270, 222, 248], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([24, 24, 249], "array")
        try store(s1, s2, s3)
        globals[249] = s0
        s0 = 5
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([0, 0], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([112, 24], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([58, 72], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([224, 16], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([248, 68], "array")
        try store(s1, s2, s3)
        globals[250] = s0
        s0 = 52
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([0, 48, 48, 48, 6, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([0, 0, 48, 48, 8, 6], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([0, 0, 48, 48, 6, 3], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([232, 222, 50, 32, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([0, 0, 48, 48, 8, 5], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([0, 0, 70, 76, 5, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([140, 136, 14, 14, 2, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([0, 0, 352, 328, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([0, 152, 32, 32, 6, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([188, 76, 42, 58, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([0, 0, 96, 48, 1, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([0, 0, 48, 48, 6, 6], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([140, 76, 48, 58, 2, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([106, 162, 88, 78, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([96, 0, 96, 48, 1, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([282, 222, 30, 30, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 16
        s3 = values([312, 222, 20, 20, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 17
        s3 = values([332, 222, 16, 16, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 18
        s3 = values([246, 222, 22, 32, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 19
        s3 = values([192, 152, 48, 48, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 20
        s3 = values([224, 0, 32, 40, 1, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 21
        s3 = values([256, 0, 32, 10, 1, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 22
        s3 = values([192, 0, 32, 40, 1, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 23
        s3 = values([256, 10, 32, 10, 1, 4], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 24
        s3 = values([264, 76, 86, 90, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 25
        s3 = values([240, 148, 12, 42, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 26
        s3 = values([192, 200, 40, 40, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 27
        s3 = values([76, 216, 82, 30, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 28
        s3 = values([180, 374, 30, 46, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 29
        s3 = values([128, 374, 52, 46, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 30
        s3 = values([128, 328, 110, 46, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 31
        s3 = values([128, 420, 70, 26, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 32
        s3 = values([132, 420, 62, 26, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 33
        s3 = values([158, 516, 18, 18, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 34
        s3 = values([250, 328, 102, 154, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 35
        s3 = values([208, 482, 144, 132, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 36
        s3 = values([0, 328, 128, 162, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 37
        s3 = values([0, 490, 104, 122, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 38
        s3 = values([0, 216, 76, 34, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 39
        s3 = values([168, 134, 22, 18, 3, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 40
        s3 = values([128, 516, 30, 48, 1, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 41
        s3 = values([192, 152, 32, 32, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 42
        s3 = values([128, 452, 30, 32, 3, 2], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 43
        s3 = values([0, 0, 14, 18, 0, 0], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 44
        s3 = values([236, 76, 24, 24, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 45
        s3 = values([240, 190, 8, 8, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 46
        s3 = values([96, 144, 96, 48, 1, 3], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 47
        s3 = values([192, 144, 48, 48, 1, 3], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 48
        s3 = values([254, 166, 96, 56, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 49
        s3 = values([158, 216, 32, 32, 1, 1], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 50
        s3 = values([0, 192, 48, 48, 4, 3], "array")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 51
        s3 = values([192, 192, 12, 12, 4, 3], "array")
        try store(s1, s2, s3)
        globals[251] = s0
        s0 = 29
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([0, 2, 4, 6, 0, 17, 13], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([32, 34, 32, 34, 1, 5, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([80, 82, 80, 82, 2, 5, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([8, 10, 12, 14, 3, 17, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([16, 17, 18, 19, 4, 17, 6], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([20, 22, 20, 22, 5, 31, 7], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([24, 26, 28, 30, 6, 65, 6], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([60, 61, 62, 63, 7, 17, 7], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([72, 74, 76, 78, 8, 17, 9], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([40, 40, 40, 40, 21, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([36, 36, 36, 36, 9, 31, 5], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([44, 44, 46, 46, 10, 31, 9], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([24, 26, 28, 30, 11, -111, 5], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([48, 50, 52, 54, 12, 81, 4], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([48, 50, 52, 54, 13, -111, 4], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([64, 65, 66, 67, 14, 96, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 16
        s3 = values([56, 57, 58, 59, 15, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 17
        s3 = values([84, 84, 85, 85, -1, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 18
        s3 = values([68, 68, 69, 69, 17, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 19
        s3 = values([64, 65, 66, 67, -1, -96, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 20
        s3 = values([94, 94, 94, 94, -1, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 21
        s3 = values([70, 70, 70, 70, 16, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 22
        s3 = values([38, 38, 38, 38, 17, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 23
        s3 = values([39, 39, 39, 39, 17, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 24
        s3 = values([71, 71, 71, 71, 17, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 25
        s3 = values([95, 95, 95, 95, -1, 32, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 26
        s3 = values([42, 42, 42, 42, 22, 31, 5], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 27
        s3 = values([86, 86, 86, 86, 23, 31, 5], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 28
        s3 = values([92, 93, 92, 93, 19, 32, 0], "[B")
        try store(s1, s2, s3)
        globals[252] = s0
        return
    }
}
