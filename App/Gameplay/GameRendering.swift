import Foundation

extension Game {
    func drawSceneBackdrop(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[165]
                switch s0 {
                case 0: pc = 120
                case 1, 3, 4, 5, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24: pc = 279
                case 2: pc = 171
                case 7, 9, 11, 13, 15, 17, 19, 21, 23: pc = 177
                case 25: pc = 224
                default: pc = 279
                }
                continue
            case 120:
                s0 = l1
                s1 = 16777215
                try setColor(s0, rgb: s1)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = 500
                s4 = 500
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s0 = Self.width
                s1 = s0
                globals[16] = s1
                globals[166] = s0
                s0 = l0
                s0 = Self.height
                s1 = s0
                globals[17] = s1
                globals[167] = s0
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 171:
                s0 = l0
                s1 = l1
                try drawSplash(s0, s1)
                return
            case 177:
                s0 = l1
                s1 = 16777215
                try setColor(s0, rgb: s1)
                s0 = l1
                s1 = 0
                s2 = globals[167]
                s3 = 4
                s2 = narrow32(s2 &- s3)
                s3 = globals[165]
                s4 = 6
                s3 = narrow32(s3 &- s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s4 = globals[166]
                s3 = narrow32(s3 &* s4)
                s4 = 9
                s3 = narrow32(s3 / (try divisor(s4)))
                s4 = 4
                s5 = 1
                s6 = 11665470
                try drawPanel(s0, s1, s2, s3, s4, s5, s6)
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                return
            case 224:
                s0 = l1
                s1 = 0
                try setColor(s0, rgb: s1)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = globals[166]
                s4 = globals[167]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = globals[166]
                s4 = globals[167]
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l1
                s1 = 7
                s2 = 0
                s3 = globals[140]
                s4 = globals[141]
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l1
                try drawTiledBackground(s0)
                s0 = globals[165]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[165] = s0
                pc = 279; continue
            case 279:
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func randomInRange(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var l3 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = l1
                if s0 < s1 { pc = 7; continue }
                s0 = l0
                return s0
            case 7:
                s0 = globals[236]
                s0 = Int(Int32.random(in: .min ... .max))
                s1 = s0
                l2 = s1
                s0 = absolute32(s0)
                s1 = 5
                s0 = narrow32(s0 % (try divisor(s1)))
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                l3 = s0
                pc = 23; continue
            case 23:
                s0 = l3
                if s0 <= 0 { pc = 40; continue }
                s0 = globals[236]
                s0 = Int(Int32.random(in: .min ... .max))
                l2 = s0
                l3 = narrow32(l3 &+ (-1))
                pc = 23; continue
            case 40:
                s0 = l2
                s0 = absolute32(s0)
                s1 = l1
                s2 = l0
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 % (try divisor(s1)))
                s1 = l0
                s0 = narrow32(s0 &+ s1)
                return s0
            default: throw Fault.game
            }
        }
    }

    func drawWrappedText(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int, _ a7: Int) throws {
        let l0 = a0
        let l1 = a1
        var l10 = 0
        var l11 = 0
        var l12 = 0
        var l13 = 0
        var l14 = 0
        var l15 = 0
        var l16 = 0
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        let l7 = a7
        var l8 = 0
        var l9 = 0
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
                s0 = 0
                l8 = s0
                s0 = 0
                l9 = s0
                s0 = l6
                s1 = l2
                s0 = narrow32(s0 &+ s1)
                l11 = s0
                pc = 12; continue
            case 12:
                s0 = l8
                s1 = l11
                if s0 >= s1 { pc = 261; continue }
                s0 = -1
                globals[247] = s0
                s0 = l1
                s0 = try object(s0).data.count
                s1 = l1
                s2 = l9
                s3 = l9
                s4 = l5
                s3 = narrow32(s3 &+ s4)
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s4 = l5
                s1 = try wrappedLineEnd(s1, s2, s3, s4)
                s0 = min(s0, s1)
                l10 = s0
                s0 = l9
                s1 = l10
                if s0 > s1 { pc = 251; continue }
                s0 = 0
                l12 = s0
                s0 = l9
                l13 = s0
                pc = 59; continue
            case 59:
                s0 = l13
                s1 = l10
                if s0 >= s1 { pc = 98; continue }
                s0 = l1
                s1 = l13
                s0 = try element(s0, s1)
                s1 = globals[244]
                if s0 != s1 { pc = 92; continue }
                s0 = l13
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                l10 = s0
                s0 = 1
                l12 = s0
                s0 = -1
                globals[247] = s0
                pc = 98; continue
            case 92:
                l13 = narrow32(l13 &+ (1))
                pc = 59; continue
            case 98:
                s0 = l8
                s1 = l2
                if s0 < s1 { pc = 251; continue }
                s0 = l8
                s1 = l11
                if s0 >= s1 { pc = 251; continue }
                s0 = l10
                s1 = l9
                s0 = narrow32(s0 &- s1)
                s1 = l12
                s0 = narrow32(s0 &- s1)
                l13 = s0
                s0 = 0
                l15 = s0
                s0 = globals[247]
                s1 = -1
                if s0 == s1 { pc = 139; continue }
                s0 = globals[247]
                l15 = s0
                pc = 165; continue
            case 139:
                s0 = l12
                if s0 != 0 { pc = 165; continue }
                s0 = l5
                s1 = l13
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l15 = s1
                s1 = l10
                s0 = narrow32(s0 &+ s1)
                s1 = l1
                s1 = try object(s1).data.count
                if s0 <= s1 { pc = 165; continue }
                s0 = 0
                l15 = s0
                pc = 165; continue
            case 165:
                s0 = l9
                s1 = l10
                s2 = l12
                s3 = l1
                s4 = l13
                s5 = l15
                s0 = try copyTextPage(s0, s1, s2, s3, s4, s5)
                l14 = s0
                s0 = globals[247]
                s1 = -1
                if s0 == s1 { pc = 234; continue }
                s0 = l14
                s0 = try object(s0).data.count
                s1 = 1
                if s0 <= s1 { pc = 234; continue }
                s0 = l14
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l16 = s0
                pc = 202; continue
            case 202:
                s0 = l16
                if s0 <= 0 { pc = 234; continue }
                s0 = l14
                s1 = l16
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 228; continue }
                s0 = l14
                s1 = l16
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = globals[245]
                try store(s0, s1, narrow16(s2))
                pc = 234; continue
            case 228:
                l16 = narrow32(l16 &+ (-1))
                pc = 202; continue
            case 234:
                s0 = l0
                s1 = l14
                s2 = l3
                s3 = l4
                s4 = l8
                s5 = l2
                s4 = narrow32(s4 &- s5)
                s5 = l7
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                try drawGlyphs(s0, s1, s2, s3)
                pc = 251; continue
            case 251:
                s0 = l10
                l9 = s0
                l8 = narrow32(l8 &+ (1))
                pc = 12; continue
            case 261:
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func copyTextPage(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l10 = 0
        var l11 = 0
        var l12 = 0
        var l13 = 0
        var l14 = 0
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        var l6 = 0
        var l7 = 0
        var l8 = 0
        var l9 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l7 = s0
                s0 = 0
                l8 = s0
                s0 = l5
                if s0 <= 0 { pc = 62; continue }
                s0 = l0
                l9 = s0
                pc = 14; continue
            case 14:
                s0 = l9
                s1 = l1
                s2 = l2
                s1 = narrow32(s1 &- s2)
                if s0 >= s1 { pc = 62; continue }
                s0 = l8
                if s0 != 0 { pc = 37; continue }
                s0 = l3
                s1 = l9
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 37; continue }
                pc = 56; continue
            case 37:
                s0 = l3
                s1 = l9
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 50; continue }
                s0 = 1
                l8 = s0
                pc = 56; continue
            case 50:
                l7 = narrow32(l7 &+ (1))
                s0 = 0
                l8 = s0
                pc = 56; continue
            case 56:
                l9 = narrow32(l9 &+ (1))
                pc = 14; continue
            case 62:
                s0 = l8
                if s0 != 0 { pc = 70; continue }
                l7 = narrow32(l7 &+ (-1))
                pc = 70; continue
            case 70:
                s0 = l4
                s1 = l5
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = try array(s0, "array")
                l6 = s0
                s0 = l7
                if s0 <= 0 { pc = 209; continue }
                s0 = l5
                s1 = l7
                s0 = narrow32(s0 / (try divisor(s1)))
                s1 = s0
                l9 = s1
                s1 = l5
                s2 = l7
                s1 = narrow32(s1 % (try divisor(s2)))
                s0 = narrow32(s0 &+ s1)
                l10 = s0
                s0 = 0
                l8 = s0
                s0 = 0
                l11 = s0
                s0 = l0
                s1 = l6
                s1 = try object(s1).data.count
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l12 = s0
                s0 = l0
                l13 = s0
                s0 = l0
                l14 = s0
                pc = 123; continue
            case 123:
                s0 = l14
                s1 = l12
                if s0 >= s1 { pc = 206; continue }
                s0 = l8
                if s0 != 0 { pc = 145; continue }
                s0 = l3
                s1 = l13
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 145; continue }
                pc = 200; continue
            case 145:
                s0 = l6
                s1 = l14
                s2 = l0
                s1 = narrow32(s1 &- s2)
                s2 = l3
                s3 = l13
                s2 = try element(s2, s3)
                try store(s0, s1, narrow16(s2))
                s0 = l3
                s1 = l13
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 169; continue }
                s0 = 1
                l8 = s0
                pc = 197; continue
            case 169:
                s0 = l11
                if s0 != 0 { pc = 184; continue }
                s0 = l14
                s1 = l10
                s0 = narrow32(s0 &+ s1)
                l14 = s0
                pc = 191; continue
            case 184:
                s0 = l14
                s1 = l9
                s0 = narrow32(s0 &+ s1)
                l14 = s0
                pc = 191; continue
            case 191:
                l11 = narrow32(l11 &+ (1))
                s0 = 0
                l8 = s0
                pc = 197; continue
            case 197:
                l13 = narrow32(l13 &+ (1))
                pc = 200; continue
            case 200:
                l14 = narrow32(l14 &+ (1))
                pc = 123; continue
            case 206:
                pc = 219; continue
            case 209:
                s0 = l3
                s1 = l0
                s2 = l6
                s3 = 0
                s4 = l4
                try copyArray(s0, from: s1, to: s2, at: s3, count: s4)
                pc = 219; continue
            case 219:
                s0 = l6
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func wrappedLineEnd(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l2 = a2
        let l3 = a3
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s1 = l2
                s0 = min(s0, s1)
                s1 = s0
                l2 = s1
                s1 = l0
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &- s2)
                if s0 != s1 { pc = 21; continue }
                s0 = l2
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                return s0
            case 21:
                s0 = l2
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = l0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 52; continue }
                s0 = l0
                s1 = l2
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 48; continue }
                s0 = l0
                s1 = l2
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                s1 = globals[244]
                if s0 != s1 { pc = 52; continue }
                pc = 48; continue
            case 48:
                s0 = l2
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                return s0
            case 52:
                s0 = -1
                l4 = s0
                pc = 55; continue
            case 55:
                s0 = l1
                s1 = l2
                if s0 >= s1 { pc = 89; continue }
                s0 = l0
                s1 = l2
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 75; continue }
                s0 = l0
                s1 = l2
                s0 = try element(s0, s1)
                s1 = globals[244]
                if s0 != s1 { pc = 83; continue }
                pc = 75; continue
            case 75:
                s0 = l0
                s1 = l2
                s0 = try element(s0, s1)
                l4 = s0
                pc = 89; continue
            case 83:
                l2 = narrow32(l2 &+ (-1))
                pc = 55; continue
            case 89:
                s0 = l4
                s1 = -1
                if s0 == s1 { pc = 106; continue }
                s0 = globals[248]
                if s0 == 0 { pc = 117; continue }
                s0 = l4
                if s0 != 0 { pc = 117; continue }
                pc = 106; continue
            case 106:
                s0 = l1
                s1 = l2
                s2 = l3
                s3 = l0
                s0 = try adjustLineBreak(s0, s1, s2, s3)
                l2 = s0
                pc = 120; continue
            case 117:
                l2 = narrow32(l2 &+ (1))
                pc = 120; continue
            case 120:
                s0 = l0
                s0 = try object(s0).data.count
                s1 = l2
                s0 = min(s0, s1)
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func adjustLineBreak(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l10 = 0
        let l2 = a2
        let l3 = a3
        var l4 = 0
        var l5 = 0
        var l6 = 0
        var l7 = 0
        var l8 = 0
        var l9 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = l2
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l4 = s0
                s0 = globals[240]
                s1 = 46
                s0 = try textIndex(s0, ofCharacter: s1)
                l5 = s0
                s0 = 0
                l6 = s0
                s0 = l4
                s1 = l1
                s0 = narrow32(s0 &- s1)
                s1 = 2
                if s0 <= s1 { pc = 118; continue }
                s0 = l1
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l7 = s1
                l8 = s0
                pc = 36; continue
            case 36:
                s0 = l8
                s1 = l3
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 65; continue }
                s0 = l3
                s1 = l8
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 65; continue }
                s0 = l3
                s1 = l8
                s0 = try element(s0, s1)
                s1 = l5
                if s0 >= s1 { pc = 65; continue }
                l8 = narrow32(l8 &+ (1))
                pc = 36; continue
            case 65:
                s0 = l8
                s1 = l7
                s0 = narrow32(s0 &- s1)
                s1 = s0
                l9 = s1
                s1 = 3
                if s0 <= s1 { pc = 115; continue }
                s0 = l3
                s1 = l9
                s2 = l4
                s3 = l1
                s2 = narrow32(s2 &- s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s3 = l7
                s0 = try findWordBreak(s0, s1, s2, s3)
                s1 = s0
                l10 = s1
                s1 = -1
                if s0 == s1 { pc = 109; continue }
                s0 = l4
                s1 = l10
                s0 = narrow32(s0 &- s1)
                globals[247] = s0
                s0 = l10
                return s0
            case 109:
                s0 = 1
                l6 = s0
                pc = 118; continue
            case 115:
                s0 = 1
                l6 = s0
                pc = 118; continue
            case 118:
                s0 = l6
                if s0 == 0 { pc = 173; continue }
                s0 = l4
                l7 = s0
                pc = 127; continue
            case 127:
                s0 = l0
                s1 = l7
                if s0 >= s1 { pc = 161; continue }
                s0 = l3
                s1 = l7
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 149; continue }
                s0 = l3
                s1 = l7
                s0 = try element(s0, s1)
                s1 = l5
                if s0 != s1 { pc = 155; continue }
                pc = 149; continue
            case 149:
                l7 = narrow32(l7 &+ (1))
                pc = 161; continue
            case 155:
                l7 = narrow32(l7 &+ (-1))
                pc = 127; continue
            case 161:
                s0 = l7
                s1 = l0
                if s0 > s1 { pc = 170; continue }
                s0 = l4
                return s0
            case 170:
                s0 = l7
                return s0
            case 173:
                s0 = l1
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func findWordBreak(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l10 = 0
        let l2 = a2
        let l3 = a3
        var l4 = 0
        var l5 = 0
        var l6 = 0
        var l7 = 0
        var l8 = 0
        var l9 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l3
                s1 = l1
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = 265
                s0 = try localizedGlyphs(s0)
                l5 = s0
                s0 = l3
                s1 = l4
                s2 = l0
                s0 = try countVowels(s0, s1, s2)
                s1 = 1
                if s0 <= s1 { pc = 225; continue }
                s0 = l3
                s1 = l2
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                pc = 29; continue
            case 29:
                s0 = l6
                s1 = l3
                if s0 <= s1 { pc = 225; continue }
                s0 = l3
                s1 = l6
                s2 = l0
                s0 = try countVowels(s0, s1, s2)
                s1 = s0
                l7 = s1
                if s0 != 0 { pc = 51; continue }
                pc = 219; continue
            case 51:
                s0 = l6
                s1 = l3
                s2 = l1
                s1 = narrow32(s1 &+ s2)
                s2 = l0
                s0 = try countVowels(s0, s1, s2)
                s1 = s0
                l8 = s1
                if s0 != 0 { pc = 69; continue }
                pc = 219; continue
            case 69:
                s0 = 0
                l9 = s0
                s0 = 0
                l10 = s0
                pc = 75; continue
            case 75:
                s0 = l10
                s1 = l5
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 107; continue }
                s0 = l5
                s1 = l10
                s0 = try element(s0, s1)
                s1 = l0
                s2 = l6
                s1 = try element(s1, s2)
                if s0 != s1 { pc = 101; continue }
                s0 = 1
                l9 = s0
                pc = 107; continue
            case 101:
                l10 = narrow32(l10 &+ (1))
                pc = 75; continue
            case 107:
                s0 = l9
                if s0 == 0 { pc = 115; continue }
                pc = 219; continue
            case 115:
                s0 = l6
                s1 = l3
                s0 = narrow32(s0 &- s1)
                l10 = s0
                s0 = l7
                s1 = l10
                if s0 == s1 { pc = 219; continue }
                s0 = l8
                s1 = l4
                s2 = l6
                s1 = narrow32(s1 &- s2)
                if s0 == s1 { pc = 219; continue }
                s0 = l0
                s1 = l6
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 != 0 { pc = 172; continue }
                s0 = l0
                s1 = l6
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 == 0 { pc = 172; continue }
                s0 = l0
                s1 = l6
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 == 0 { pc = 216; continue }
                pc = 172; continue
            case 172:
                s0 = l0
                s1 = l6
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 == 0 { pc = 194; continue }
                s0 = l0
                s1 = l6
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 != 0 { pc = 216; continue }
                pc = 194; continue
            case 194:
                s0 = l0
                s1 = l6
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 != 0 { pc = 219; continue }
                s0 = l0
                s1 = l6
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 != 0 { pc = 219; continue }
                pc = 216; continue
            case 216:
                s0 = l6
                return s0
            case 219:
                l6 = narrow32(l6 &+ (-1))
                pc = 29; continue
            case 225:
                s0 = -1
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func isVowelGlyph(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l1 = s0
                pc = 2; continue
            case 2:
                s0 = l1
                s1 = globals[246]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 27; continue }
                s0 = l0
                s1 = globals[246]
                s2 = l1
                s1 = try element(s1, s2)
                if s0 != s1 { pc = 21; continue }
                s0 = 1
                return s0
            case 21:
                l1 = narrow32(l1 &+ (1))
                pc = 2; continue
            case 27:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func countVowels(_ a0: Int, _ a1: Int, _ a2: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        var l3 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l3 = s0
                s0 = l0
                l4 = s0
                pc = 5; continue
            case 5:
                s0 = l4
                s1 = l1
                if s0 >= s1 { pc = 30; continue }
                s0 = l2
                s1 = l4
                s0 = try element(s0, s1)
                s0 = try isVowelGlyph(s0)
                if s0 == 0 { pc = 24; continue }
                l3 = narrow32(l3 &+ (1))
                pc = 24; continue
            case 24:
                l4 = narrow32(l4 &+ (1))
                pc = 5; continue
            case 30:
                s0 = l3
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func wrappedLineCount(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var l5 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 4; continue
            case 4:
                s0 = l3
                s1 = l0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 72; continue }
                s0 = l0
                s1 = l3
                s2 = l3
                s3 = l1
                s2 = narrow32(s2 &+ s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s3 = l1
                s0 = try wrappedLineEnd(s0, s1, s2, s3)
                l4 = s0
                s0 = l3
                l5 = s0
                pc = 26; continue
            case 26:
                s0 = l5
                s1 = l4
                if s0 >= s1 { pc = 58; continue }
                s0 = l0
                s1 = l5
                s0 = try element(s0, s1)
                s1 = globals[244]
                if s0 != s1 { pc = 52; continue }
                s0 = l5
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                pc = 58; continue
            case 52:
                l5 = narrow32(l5 &+ (1))
                pc = 26; continue
            case 58:
                s0 = l0
                s0 = try object(s0).data.count
                s1 = l4
                s0 = min(s0, s1)
                l3 = s0
                l2 = narrow32(l2 &+ (1))
                pc = 4; continue
            case 72:
                s0 = l2
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func readOptionValue(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        var l1 = a1
        var l2 = 0
        var l3 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 4; continue
            case 4:
                s0 = l1
                if s0 <= 0 { pc = 36; continue }
                s0 = l2
                l3 = s0
                s0 = l0
                s1 = 59
                s2 = l2
                s0 = try textIndex(s0, ofCharacter: s1, from: s2)
                s1 = s0
                l2 = s1
                s1 = -1
                if s0 != s1 { pc = 25; continue }
                s0 = 0
                return s0
            case 25:
                l2 = narrow32(l2 &+ (1))
                s0 = l1
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow8(s0)
                l1 = s0
                pc = 4; continue
            case 36:
                s0 = l0
                s1 = l3
                s2 = l2
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s0 = try sliceText(s0, from: s1, to: s2)
                return s0
            default: throw Fault.game
            }
        }
    }

    func drawPanel(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        s0 = l0
        s1 = l1
        s2 = l2
        s3 = l3
        s4 = l4
        s5 = l5
        s6 = l6
        s7 = 12500156
        s8 = 4342338
        try drawStyledPanel(s0, s1, s2, s3, s4, s5, s6, s7, s8)
        return
    }

    func drawStyledPanel(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int, _ a7: Int, _ a8: Int) throws {
        let l0 = a0
        let l1 = a1
        var l10 = 0
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        let l7 = a7
        let l8 = a8
        var l9 = 0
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
                s0 = l0
                s1 = 0
                try setStrokeStyle(s0, style: s1)
                s0 = l0
                s1 = l1
                s2 = l2
                s3 = l3
                s4 = l4
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l5
                if s0 == 0 { pc = 30; continue }
                s0 = l7
                l9 = s0
                s0 = l8
                l10 = s0
                pc = 38; continue
            case 30:
                s0 = l8
                l9 = s0
                s0 = l7
                l10 = s0
                pc = 38; continue
            case 38:
                s0 = l6
                if s0 < 0 { pc = 62; continue }
                s0 = l0
                s1 = l6
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = l1
                s2 = l2
                s3 = l3
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s4 = l4
                s5 = 1
                s4 = narrow32(s4 &- s5)
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 62; continue
            case 62:
                s0 = l0
                s1 = l10
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = l1
                s2 = l2
                s3 = l3
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s4 = l4
                s5 = 1
                s4 = narrow32(s4 &- s5)
                try drawRect(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s1 = l9
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = l1
                s2 = l2
                s3 = l1
                s4 = l3
                s3 = narrow32(s3 &+ s4)
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s4 = l2
                try drawLine(s0, fromX: s1, y: s2, toX: s3, y: s4)
                s0 = l0
                s1 = l1
                s2 = l2
                s3 = l1
                s4 = l2
                s5 = l4
                s4 = narrow32(s4 &+ s5)
                s5 = 2
                s4 = narrow32(s4 &- s5)
                try drawLine(s0, fromX: s1, y: s2, toX: s3, y: s4)
                return
            default: throw Fault.game
            }
        }
    }

    func drawSprite(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        s0 = l0
        s1 = l1
        s2 = l2
        s3 = l3
        s4 = l4
        s5 = 0
        s6 = 0
        s7 = 0
        s8 = 0
        try drawSpriteRegion(s0, s1, s2, s3, s4, s5, s6, s7, s8)
        return
    }

    func drawSpriteRegion(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int, _ a7: Int, _ a8: Int) throws {
        let l0 = a0
        let l1 = a1
        var l10 = 0
        var l11 = 0
        var l12 = 0
        var l13 = 0
        var l14 = 0
        var l15 = 0
        var l16 = 0
        var l17 = 0
        var l18 = 0
        var l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        let l7 = a7
        let l8 = a8
        var l9 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[251]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                l9 = s0
                s0 = globals[251]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                l10 = s0
                s0 = l3
                s1 = l9
                s0 = narrow32(s0 &+ s1)
                if s0 <= 0 { pc = 48; continue }
                s0 = l3
                s1 = globals[16]
                if s0 >= s1 { pc = 48; continue }
                s0 = l4
                s1 = l10
                s0 = narrow32(s0 &+ s1)
                if s0 <= 0 { pc = 48; continue }
                s0 = l4
                s1 = globals[17]
                if s0 < s1 { pc = 49; continue }
                pc = 48; continue
            case 48:
                return
            case 49:
                s0 = l3
                s1 = l9
                s0 = narrow32(s0 &+ s1)
                s1 = globals[16]
                s0 = narrow32(s0 &- s1)
                l11 = s0
                s0 = l4
                s1 = l10
                s0 = narrow32(s0 &+ s1)
                s1 = globals[17]
                s0 = narrow32(s0 &- s1)
                l12 = s0
                s0 = l5
                s1 = l3
                if s1 >= 0 { pc = 81; continue }
                s1 = l3
                s1 = narrow32(0 &- s1)
                pc = 82; continue
            case 81:
                s1 = 0
                pc = 82; continue
            case 82:
                s0 = max(s0, s1)
                l13 = s0
                s0 = l6
                s1 = l11
                if s1 <= 0 { pc = 99; continue }
                s1 = l11
                pc = 100; continue
            case 99:
                s1 = 0
                pc = 100; continue
            case 100:
                s0 = max(s0, s1)
                l14 = s0
                s0 = l7
                s1 = l4
                if s1 >= 0 { pc = 118; continue }
                s1 = l4
                s1 = narrow32(0 &- s1)
                pc = 119; continue
            case 118:
                s1 = 0
                pc = 119; continue
            case 119:
                s0 = max(s0, s1)
                l15 = s0
                s0 = l8
                s1 = l12
                if s1 <= 0 { pc = 136; continue }
                s1 = l12
                pc = 137; continue
            case 136:
                s1 = 0
                pc = 137; continue
            case 137:
                s0 = max(s0, s1)
                l16 = s0
                s0 = 0
                l17 = s0
                s0 = l2
                s1 = globals[251]
                s2 = l1
                s1 = try element(s1, s2)
                s2 = 4
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 180; continue }
                s0 = l2
                s1 = globals[251]
                s2 = l1
                s1 = try element(s1, s2)
                s2 = 4
                s1 = try element(s1, s2)
                s0 = narrow32(s0 / (try divisor(s1)))
                l17 = s0
                s0 = l2
                s1 = l17
                s2 = globals[251]
                s3 = l1
                s2 = try element(s2, s3)
                s3 = 4
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                l2 = s0
                pc = 180; continue
            case 180:
                s0 = l0
                s1 = l3
                s2 = l13
                s1 = narrow32(s1 &+ s2)
                s2 = l4
                s3 = l15
                s2 = narrow32(s2 &+ s3)
                s3 = globals[251]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = l14
                s3 = narrow32(s3 &- s4)
                s4 = l13
                s3 = narrow32(s3 &- s4)
                s4 = globals[251]
                s5 = l1
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                s5 = l16
                s4 = narrow32(s4 &- s5)
                s5 = l15
                s4 = narrow32(s4 &- s5)
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = globals[243]
                s1 = globals[251]
                s2 = l1
                s1 = try element(s1, s2)
                s2 = 5
                s1 = try element(s1, s2)
                s0 = try element(s0, s1)
                s1 = s0
                l18 = s1
                if s0 != 0 { pc = 237; continue }
                return
            case 237:
                s0 = l0
                s1 = l18
                s2 = l3
                s3 = l2
                s4 = globals[251]
                s5 = l1
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[251]
                s4 = l1
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = l4
                s4 = globals[251]
                s5 = l1
                s4 = try element(s4, s5)
                s5 = 1
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &- s4)
                s4 = l17
                s5 = globals[251]
                s6 = l1
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &- s4)
                s4 = 20
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                return
            default: throw Fault.game
            }
        }
    }

    func loadSpriteSheet(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                pc = 3; continue
            case 3:
                s0 = globals[243]
                if s0 != 0 { pc = 17; continue }
                s0 = 7
                s0 = try array(s0, "array")
                globals[243] = s0
                pc = 17; continue
            case 17:
                s0 = globals[243]
                s1 = l0
                s2 = globals[237]
                s3 = l0
                s2 = try element(s2, s3)
                s2 = try loadSprite(s2)
                try store(s0, s1, s2)
                pc = 30; continue
            case 30:
                pc = 34; continue
            case 33:
                pc = 34; continue
            case 34:
                return
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 3 && pc < 30 { pc = 33; continue }
                throw error
            }
        }
    }

    func loadSprite(_ name: Int) throws -> Int {
        try png(named: text(name) + ".png")
    }

    func loadLocalization() throws {
        let localization = try decodeResource("localization.en.json", as: GameLocalization.self)
        let configuration = try decodeResource("game-config.json", as: GameConfiguration.self)
        let glyphIndices = Dictionary(localization.glyphAlphabet.utf16.enumerated().map { ($1, $0) },
                                      uniquingKeysWith: { first, _ in first })
        guard let lineBreak = glyphIndices[95], let hyphen = glyphIndices[45],
              let lastID = localization.strings.keys.max(), (1...Int(Int16.max)).contains(lastID)
        else { throw Fault.format }

        var messages = Array(repeating: 0, count: lastID + 1)
        for id in 1...lastID {
            guard let message = localization.strings[id] else { continue }
            let glyphs = try message.utf16.map { unit in
                if unit == 10 { return lineBreak }
                guard let glyph = glyphIndices[unit] else { throw Fault.format }
                return glyph
            }
            messages[id] = values(glyphs)
        }

        let fontSheet = try object(element(globals[243], 0))
        let fontMetrics = try element(globals[251], 43)
        let columns = try narrow8(fontSheet.width / divisor(globals[234]))
        globals[238] = columns
        try store(fontMetrics, 4, columns)
        if configuration.usesSystemFont {
            globals[234] = Self.characterWidth
            globals[235] = Self.fontHeight
            try store(fontMetrics, 2, Self.characterWidth)
            try store(fontMetrics, 3, Self.fontHeight)
        }
        globals[240] = string(localization.glyphAlphabet)
        globals[241] = configuration.usesSystemFont ? 1 : 0
        globals[242] = values(messages)
        globals[244] = lineBreak
        globals[245] = hyphen
        globals[246] = try localizedGlyphs(.vowels)

        globals[248] = configuration.adjustLineBreaksAtSpaces ? 1 : 0
        globals[88] = configuration.usesHardwareSoftKeys ? 1 : 0
        globals[278] = configuration.leftSoftKey
        globals[279] = configuration.rightSoftKey
        globals[280] = configuration.alternateLeftSoftKey
        globals[281] = configuration.alternateRightSoftKey
        globals[282] = configuration.showsWebsiteMenuItems ? 1 : 0
        globals[132] = configuration.showsScoreDownloadItem ? 1 : 0
        self.configuration = configuration
    }

    func localizedGlyphs(_ message: MessageID) throws -> Int {
        try localizedGlyphs(message.rawValue)
    }

    func localizedGlyphs(_ id: Int) throws -> Int {
        let messages = try object(globals[242]).data
        return messages.indices.contains(id) ? messages[id] : 0
    }

    func drawString(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        s0 = l0
        s1 = l1
        s1 = try encodeGlyphs(s1)
        s2 = l2
        s3 = l3
        try drawGlyphs(s0, s1, s2, s3)
        return
    }

    func drawGlyphs(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        s0 = l0
        s1 = l1
        s2 = l2
        s3 = l3
        s4 = 0
        s5 = 0
        try drawClippedGlyphs(s0, s1, s2, s3, s4, s5)
        return
    }

    func drawClippedGlyphs(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        var l6 = 0
        var l7 = 0
        var l8 = 0
        var l9 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = globals[241]
                if s0 == 0 { pc = 22; continue }
                s0 = l0
                if s0 == 0 { pc = 22; continue }
                s0 = l0
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 22; continue
            case 22:
                s0 = l2
                l6 = s0
                s0 = 0
                l7 = s0
                pc = 28; continue
            case 28:
                s0 = l7
                s1 = l1
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 246; continue }
                s0 = l1
                s1 = l7
                s0 = try element(s0, s1)
                s1 = s0
                l8 = s1
                s1 = -1
                if s0 == s1 { pc = 240; continue }
                s0 = globals[241]
                if s0 != 0 { pc = 62; continue }
                s0 = l2
                s1 = l7
                s2 = globals[234]
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                pc = 62; continue
            case 62:
                s0 = l3
                s1 = globals[235]
                s0 = narrow32(s0 &+ s1)
                if s0 <= 0 { pc = 240; continue }
                s0 = l3
                s1 = globals[17]
                if s0 >= s1 { pc = 240; continue }
                s0 = l4
                s1 = l5
                if s0 == s1 { pc = 88; continue }
                s0 = 1
                pc = 89; continue
            case 88:
                s0 = 0
                pc = 89; continue
            case 89:
                s1 = s0
                l9 = s1
                if s0 != 0 { pc = 112; continue }
                s0 = l6
                s1 = globals[234]
                s0 = narrow32(s0 &+ s1)
                if s0 <= 0 { pc = 112; continue }
                s0 = l6
                s1 = globals[16]
                if s0 < s1 { pc = 135; continue }
                pc = 112; continue
            case 112:
                s0 = l9
                if s0 == 0 { pc = 240; continue }
                s0 = l6
                s1 = l4
                if s0 < s1 { pc = 240; continue }
                s0 = l6
                s1 = globals[234]
                s0 = narrow32(s0 &+ s1)
                s1 = l5
                if s0 > s1 { pc = 240; continue }
                pc = 135; continue
            case 135:
                s0 = globals[241]
                if s0 == 0 { pc = 229; continue }
                pc = 141; continue
            case 141:
                s0 = l0
                s1 = 5
                s2 = 5
                s3 = 5
                try setColor(s0, red: s1, green: s2, blue: s3)
                s0 = l0
                s1 = globals[240]
                s2 = l8
                s3 = 1
                s4 = l6
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s5 = l3
                s6 = 1
                s5 = narrow32(s5 &+ s6)
                s6 = 20
                try drawSubstring(s0, text: s1, start: s2, count: s3, x: s4, y: s5, anchor: s6)
                s0 = l0
                s1 = 254
                s2 = 250
                s3 = 254
                try setColor(s0, red: s1, green: s2, blue: s3)
                s0 = l0
                s1 = globals[240]
                s2 = l8
                s3 = 1
                s4 = l6
                s5 = l3
                s6 = 20
                try drawSubstring(s0, text: s1, start: s2, count: s3, x: s4, y: s5, anchor: s6)
                s0 = l6
                s2 = globals[240]
                s3 = l8
                s4 = 1
                s1 = s4 * Self.characterWidth
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                pc = 212; continue
            case 212:
                pc = 240; continue
            case 215:
                s0 = l2
                s1 = l7
                s2 = globals[234]
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                pc = 240; continue
            case 229:
                s0 = l0
                s1 = 43
                s2 = l8
                s3 = l6
                s4 = l3
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 240; continue
            case 240:
                l7 = narrow32(l7 &+ (1))
                pc = 28; continue
            case 246:
                return
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 141 && pc < 212 { pc = 215; continue }
                throw error
            }
        }
    }

    @discardableResult func encodeGlyphs(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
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
                s0 = try object(s0).text.utf16.count
                s1 = s0
                l1 = s1
                s0 = try array(s0, "array")
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 11; continue
            case 11:
                s0 = l3
                s1 = l1
                if s0 >= s1 { pc = 37; continue }
                s0 = l2
                s1 = l3
                s2 = globals[240]
                s3 = l0
                s4 = l3
                s3 = try characterCode(s3, at: s4)
                s2 = try textIndex(s2, ofCharacter: s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                l3 = narrow32(l3 &+ (1))
                pc = 11; continue
            case 37:
                s0 = l2
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func formatLocalizedGlyphs(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var l5 = 0
        var l6 = 0
        var l7 = 0
        var l8 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = l0
                s0 = try localizedString(s0)
                l2 = s0
                s0 = 0
                l3 = s0
                s0 = make("StringBuffer")
                s1 = s0
                l4 = s0
                s0 = l2
                s0 = try object(s0).text.utf16.count
                l5 = s0
                s0 = 0
                l6 = s0
                pc = 25; continue
            case 25:
                s0 = l6
                s1 = l5
                if s0 >= s1 { pc = 280; continue }
                s0 = l3
                if s0 == 0 { pc = 201; continue }
                s0 = 0
                l3 = s0
                s0 = l2
                s1 = 125
                s2 = l6
                s0 = try textIndex(s0, ofCharacter: s1, from: s2)
                s1 = s0
                l7 = s1
                s1 = -1
                if s0 <= s1 { pc = 181; continue }
                pc = 53; continue
            case 53:
                s0 = l2
                s1 = l6
                s2 = l7
                s0 = try sliceText(s0, from: s1, to: s2)
                s0 = try parseInt32(s0)
                s1 = s0
                l8 = s1
                s1 = l1
                s1 = try object(s1).data.count
                if s0 < s1 { pc = 79; continue }
                s0 = l7
                l6 = s0
                pc = 153; continue
            case 79:
                s0 = l1
                s1 = l8
                s0 = try element(s0, s1)
                s0 = isType(s0, "Short")
                if s0 == 0 { pc = 111; continue }
                s0 = l4
                s1 = l1
                s2 = l8
                s1 = try element(s1, s2)
                s1 = try object(s1).number
                s1 = try localizedString(s1)
                s0 = try appendText(s0, from: s1)
                pc = 153; continue
            case 111:
                s0 = l1
                s1 = l8
                s0 = try element(s0, s1)
                s0 = isType(s0, "[B")
                if s0 == 0 { pc = 143; continue }
                s0 = l4
                s1 = l1
                s2 = l8
                s1 = try element(s1, s2)
                s1 = try decodeGlyphs(s1)
                s0 = try appendText(s0, from: s1)
                pc = 153; continue
            case 143:
                s0 = l4
                s1 = l1
                s2 = l8
                s1 = try element(s1, s2)
                s0 = try appendText(s0, from: s1)
                pc = 153; continue
            case 153:
                s0 = l7
                l6 = s0
                pc = 157; continue
            case 157:
                pc = 274; continue
            case 160:
                s0 = l4
                s1 = 123
                s0 = try appendText(s0, character: s1)
                s1 = l2
                s2 = l6
                s1 = try characterCode(s1, at: s2)
                s0 = try appendText(s0, character: s1)
                pc = 274; continue
            case 181:
                s0 = l4
                s1 = 123
                s0 = try appendText(s0, character: s1)
                s1 = l2
                s2 = l6
                s1 = try characterCode(s1, at: s2)
                s0 = try appendText(s0, character: s1)
                pc = 274; continue
            case 201:
                s0 = l2
                s1 = l6
                s0 = try characterCode(s0, at: s1)
                s1 = 123
                if s0 != s1 { pc = 262; continue }
                s0 = l2
                s1 = 123
                s2 = l6
                s3 = 1
                s2 = narrow32(s2 &+ s3)
                s0 = try textIndex(s0, ofCharacter: s1, from: s2)
                s1 = s0
                l7 = s1
                s1 = -1
                if s0 <= s1 { pc = 257; continue }
                s0 = l7
                s1 = l2
                s2 = 125
                s3 = l6
                s1 = try textIndex(s1, ofCharacter: s2, from: s3)
                if s0 >= s1 { pc = 257; continue }
                s0 = l4
                s1 = l2
                s2 = l6
                s1 = try characterCode(s1, at: s2)
                s0 = try appendText(s0, character: s1)
                pc = 274; continue
            case 257:
                s0 = 1
                l3 = s0
                pc = 274; continue
            case 262:
                s0 = l4
                s1 = l2
                s2 = l6
                s1 = try characterCode(s1, at: s2)
                s0 = try appendText(s0, character: s1)
                pc = 274; continue
            case 274:
                l6 = narrow32(l6 &+ (1))
                pc = 25; continue
            case 280:
                s0 = l4
                s0 = try string(object(s0).text)
                s0 = try encodeGlyphs(s0)
                return s0
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 53 && pc < 157 { pc = 160; continue }
                throw error
            }
        }
    }

    @discardableResult func localizedString(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = make("StringBuffer")
                s1 = s0
                l1 = s0
                s0 = l0
                s0 = try localizedGlyphs(s0)
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 15; continue
            case 15:
                s0 = l3
                s1 = l2
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 45; continue }
                pc = 21; continue
            case 21:
                s0 = l1
                s1 = globals[240]
                s2 = l2
                s3 = l3
                s2 = try element(s2, s3)
                s1 = try characterCode(s1, at: s2)
                s0 = try appendText(s0, character: s1)
                pc = 35; continue
            case 35:
                pc = 39; continue
            case 38:
                pc = 39; continue
            case 39:
                l3 = narrow32(l3 &+ (1))
                pc = 15; continue
            case 45:
                s0 = l1
                s0 = try string(object(s0).text)
                return s0
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 21 && pc < 35 { pc = 38; continue }
                throw error
            }
        }
    }

    @discardableResult func decodeGlyphs(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = make("StringBuffer")
                s1 = s0
                l1 = s0
                s0 = 0
                l2 = s0
                pc = 10; continue
            case 10:
                s0 = l2
                s1 = l0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 40; continue }
                pc = 16; continue
            case 16:
                s0 = l1
                s1 = globals[240]
                s2 = l0
                s3 = l2
                s2 = try element(s2, s3)
                s1 = try characterCode(s1, at: s2)
                s0 = try appendText(s0, character: s1)
                pc = 30; continue
            case 30:
                pc = 34; continue
            case 33:
                pc = 34; continue
            case 34:
                l2 = narrow32(l2 &+ (1))
                pc = 10; continue
            case 40:
                s0 = l1
                s0 = try string(object(s0).text)
                return s0
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 16 && pc < 30 { pc = 33; continue }
                throw error
            }
        }
    }

    @discardableResult func roundsUpForLayout(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = l1
                s0 = narrow32(s0 % (try divisor(s1)))
                s1 = l1
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s2 = l1
                s3 = 1
                s2 = narrow32(s2 &+ s3)
                s3 = 2
                s2 = narrow32(s2 % (try divisor(s3)))
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 17; continue }
                s0 = 1
                return s0
            case 17:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func bitIsSet(_ byte: Int, _ bit: Int) throws -> Int {
        (byte >> (bit & 31)) & 1
    }

    @discardableResult func setBit(_ byte: Int, _ bit: Int, _ enabled: Int) throws -> Int {
        let mask = 1 << (bit & 31)
        return narrow8(enabled == 0 ? byte & (255 &- mask) : byte | mask)
    }
}
