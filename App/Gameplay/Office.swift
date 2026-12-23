import Foundation

extension Game {
    func drawOfficeHintIcon(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[114]
                if s0 == 0 { pc = 74; continue }
                s0 = globals[113]
                if s0 != 0 { pc = 74; continue }
                s0 = globals[135]
                s1 = globals[137]
                if s0 != s1 { pc = 74; continue }
                s0 = globals[136]
                s1 = globals[138]
                if s0 != s1 { pc = 74; continue }
                s0 = globals[92]
                s1 = 12
                if s0 <= s1 { pc = 74; continue }
                s0 = l0
                s1 = globals[16]
                s2 = globals[251]
                s3 = 38
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s2 = globals[167]
                s3 = globals[251]
                s4 = 9
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[186]
                s2 = narrow32(s2 &+ s3)
                s3 = 2
                s4 = 5
                try drawActionIcon(s0, s1, s2, s3, s4)
                pc = 74; continue
            case 74:
                return
            default: throw Fault.game
            }
        }
    }

    func drawOffice(_ a0: Int) throws {
        let l0 = a0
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
                s0 = 1
                globals[100] = s0
                s0 = globals[109]
                if s0 == 0 { pc = 65; continue }
                s0 = globals[140]
                if s0 > 0 { pc = 30; continue }
                s0 = globals[141]
                s1 = globals[251]
                s2 = 28
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                if s0 <= s1 { pc = 65; continue }
                pc = 30; continue
            case 30:
                s0 = globals[28]
                s1 = 0
                try setColor(s0, rgb: s1)
                s0 = globals[28]
                s1 = 0
                s2 = 0
                s3 = globals[166]
                s4 = globals[167]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = globals[28]
                s1 = 0
                s2 = 0
                s3 = globals[166]
                s4 = globals[167]
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 65; continue
            case 65:
                s0 = l0
                try drawOfficeSelection(s0)
                s0 = l0
                s1 = 40
                s2 = 0
                s3 = globals[135]
                s4 = globals[136]
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = globals[135]
                s1 = globals[136]
                s2 = globals[251]
                s3 = 40
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s3 = globals[251]
                s4 = 40
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                try layoutMenuTouchRegions(s0, s1, s2, s3)
                s0 = globals[114]
                if s0 == 0 { pc = 143; continue }
                s0 = globals[92]
                s1 = 12
                if s0 <= s1 { pc = 143; continue }
                s0 = l0
                s1 = 39
                s2 = 2
                s3 = globals[135]
                s4 = globals[251]
                s5 = 40
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[136]
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 143; continue
            case 143:
                s0 = l0
                s1 = globals[135]
                s2 = globals[136]
                s3 = 1
                try drawContextIcon(s0, s1, s2, s3)
                s0 = 0
                globals[100] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func drawOfficeSelection(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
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
                s0 = globals[109]
                if s0 == 0 { pc = 325; continue }
                s0 = 0
                l1 = s0
                s0 = globals[28]
                s1 = 7
                s2 = 0
                s3 = globals[140]
                s4 = globals[141]
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = 1
                l2 = s0
                pc = 25; continue
            case 25:
                s0 = l2
                s1 = 5
                if s0 >= s1 { pc = 150; continue }
                s0 = globals[143]
                s1 = globals[142]
                s2 = l2
                s1 = try element(s1, s2)
                s0 = try containsItem(s0, s1)
                if s0 != 0 { pc = 90; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 6
                s2 = l2
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                s1 = 1
                if s0 != s1 { pc = 90; continue }
                s0 = globals[28]
                s1 = 34
                s2 = l2
                s1 = narrow32(s1 &+ s2)
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s1 = narrow8(s1)
                s2 = 0
                s3 = globals[250]
                s4 = l2
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                s4 = globals[250]
                s5 = l2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = try element(s4, s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 90; continue
            case 90:
                s0 = mission.crew.members
                s1 = globals[142]
                s2 = l2
                s1 = try element(s1, s2)
                s0 = try containsItem(s0, s1)
                if s0 == 0 { pc = 144; continue }
                s0 = globals[28]
                s1 = 39
                s2 = 0
                s3 = globals[249]
                s4 = 2
                s5 = l2
                s4 = narrow32(s4 &+ s5)
                s4 = narrow16(s4)
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                s4 = globals[251]
                s5 = 39
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = globals[249]
                s5 = 2
                s6 = l2
                s5 = narrow32(s5 &+ s6)
                s5 = narrow16(s5)
                s4 = try element(s4, s5)
                s5 = 1
                s4 = try element(s4, s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 144; continue
            case 144:
                l2 = narrow32(l2 &+ (1))
                pc = 25; continue
            case 150:
                s0 = globals[28]
                s1 = 29
                s2 = 0
                s3 = 0
                s4 = 0
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = globals[249]
                s1 = 8
                s0 = try element(s0, s1)
                s1 = 0
                s2 = globals[251]
                s3 = 29
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                try store(s0, s1, s2)
                s0 = globals[249]
                s1 = 8
                s0 = try element(s0, s1)
                s1 = 1
                s2 = globals[251]
                s3 = 29
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                try store(s0, s1, s2)
                s0 = 0
                s1 = globals[251]
                s2 = 29
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                pc = 208; continue
            case 208:
                s0 = l1
                s1 = globals[166]
                s2 = globals[251]
                s3 = 30
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                if s0 >= s1 { pc = 249; continue }
                s0 = globals[28]
                s1 = 28
                s2 = 0
                s3 = l1
                s4 = 0
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l1
                s1 = globals[251]
                s2 = 28
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                pc = 208; continue
            case 249:
                s0 = globals[28]
                s1 = 30
                s2 = 0
                s3 = globals[166]
                s4 = globals[251]
                s5 = 30
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &- s4)
                s4 = 0
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = globals[249]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = 0
                s2 = globals[166]
                s3 = globals[251]
                s4 = 30
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s2 = narrow32(s2 &- s3)
                try store(s0, s1, s2)
                s0 = globals[249]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = 1
                s2 = globals[251]
                s3 = 30
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                try store(s0, s1, s2)
                s0 = globals[28]
                try drawCrewBalance(s0)
                s0 = globals[28]
                try drawAttemptCount(s0)
                s0 = 1
                globals[111] = s0
                pc = 325; continue
            case 325:
                s0 = 0
                globals[109] = s0
                s0 = globals[112]
                if s0 == 0 { pc = 341; continue }
                s0 = globals[28]
                try drawOfficePanel(s0)
                pc = 341; continue
            case 341:
                s0 = 0
                globals[112] = s0
                s0 = globals[111]
                if s0 == 0 { pc = 404; continue }
                s0 = globals[139]
                s1 = 3
                if s0 == s1 { pc = 387; continue }
                s0 = globals[139]
                s1 = 4
                if s0 == s1 { pc = 387; continue }
                s0 = globals[139]
                s1 = 5
                if s0 == s1 { pc = 387; continue }
                s0 = globals[139]
                s1 = 6
                if s0 == s1 { pc = 387; continue }
                s0 = globals[139]
                s1 = 2
                if s0 != s1 { pc = 404; continue }
                pc = 387; continue
            case 387:
                s0 = globals[125]
                mission.crew.selectedMember = s0
                s0 = globals[28]
                s1 = 1
                try drawCrewSelection(s0, s1)
                s0 = 0
                globals[111] = s0
                pc = 404; continue
            case 404:
                s0 = l0
                s1 = globals[27]
                s2 = 0
                s3 = 0
                s4 = 0
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                return
            default: throw Fault.game
            }
        }
    }

    func drawContextIcon(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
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
        var s6 = 0
        var s7 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[171]
                if s0 != 0 { pc = 7; continue }
                return
            case 7:
                s0 = l3
                if s0 == 0 { pc = 26; continue }
                s0 = l1
                s1 = globals[137]
                if s0 != s1 { pc = 25; continue }
                s0 = l2
                s1 = globals[138]
                if s0 == s1 { pc = 26; continue }
                pc = 25; continue
            case 25:
                return
            case 26:
                s0 = globals[157]
                if s0 != 0 { pc = 33; continue }
                return
            case 33:
                s0 = l2
                s1 = 60
                if s0 <= s1 { pc = 44; continue }
                s0 = -14
                pc = 46; continue
            case 44:
                s0 = 14
                pc = 46; continue
            case 46:
                l4 = s0
                s0 = l2
                l5 = s0
                s0 = l1
                l6 = s0
                s0 = 2
                l7 = s0
                pc = 57; continue
            case 57:
                s0 = l7
                s1 = -1
                if s0 <= s1 { pc = 134; continue }
                s0 = l6
                s1 = globals[166]
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s2 = l6
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                s0 = l5
                s1 = l4
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                s0 = l0
                s1 = 15
                s2 = l7
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                s2 = 0
                s3 = l6
                s4 = globals[251]
                s5 = 15
                s6 = l7
                s5 = narrow32(s5 &+ s6)
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = l5
                s5 = globals[251]
                s6 = 15
                s7 = l7
                s6 = narrow32(s6 &+ s7)
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                l7 = narrow32(l7 &+ (-1))
                pc = 57; continue
            case 134:
                s0 = globals[166]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = 7
                s2 = globals[251]
                s3 = 18
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &* s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                l6 = s0
                s0 = l5
                s1 = l4
                s2 = globals[251]
                s3 = 3
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s1 = narrow32(s1 &- s2)
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                s0 = l6
                globals[158] = s0
                s0 = l5
                s1 = globals[251]
                s2 = 3
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s2 = globals[235]
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[159] = s0
                s0 = 7
                s1 = globals[251]
                s2 = 18
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &* s1)
                globals[160] = s0
                s0 = globals[162]
                s1 = globals[158]
                s2 = globals[160]
                s1 = narrow32(s1 &+ s2)
                if s0 <= s1 { pc = 233; continue }
                s0 = globals[158]
                s1 = globals[160]
                s0 = narrow32(s0 &+ s1)
                globals[162] = s0
                pc = 233; continue
            case 233:
                s0 = l0
                s1 = 3
                s2 = 0
                s3 = l6
                s4 = globals[251]
                s5 = 3
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 3
                s2 = 0
                s3 = l6
                s4 = 7
                s5 = globals[251]
                s6 = 18
                s5 = try element(s5, s6)
                s6 = 2
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[251]
                s5 = 3
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = 0
                l7 = s0
                pc = 288; continue
            case 288:
                s0 = l7
                s1 = 7
                if s0 >= s1 { pc = 325; continue }
                s0 = l0
                s1 = 18
                s2 = 0
                s3 = l6
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l6
                s1 = globals[251]
                s2 = 18
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                l7 = narrow32(l7 &+ (1))
                pc = 288; continue
            case 325:
                return
            default: throw Fault.game
            }
        }
    }

    func drawCrewBalance(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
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
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[149]
                s0 = string(String(s0))
                s0 = try encodeGlyphs(s0)
                s1 = s0
                l1 = s1
                s0 = try object(s0).data.count
                s1 = globals[234]
                s0 = narrow32(s0 &* s1)
                l2 = s0
                s0 = globals[251]
                s1 = 29
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                l3 = s0
                s0 = globals[166]
                s1 = globals[251]
                s2 = 30
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                s1 = globals[251]
                s2 = 31
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                l4 = s0
                s0 = globals[251]
                s1 = 28
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                s1 = globals[251]
                s2 = 32
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l5 = s0
                s0 = l3
                s1 = globals[251]
                s2 = 31
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l6 = s0
                s0 = l5
                s1 = globals[251]
                s2 = 32
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s2 = globals[235]
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                l7 = s0
                s0 = globals[28]
                s1 = 31
                s2 = 0
                s3 = l3
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l3
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = l4
                if s0 >= s1 { pc = 270; continue }
                s0 = l4
                s1 = l3
                s0 = narrow32(s0 &- s1)
                s1 = globals[251]
                s2 = 31
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                if s0 <= s1 { pc = 148; continue }
                s0 = 1
                pc = 149; continue
            case 148:
                s0 = 0
                pc = 149; continue
            case 149:
                l8 = s0
                s0 = globals[28]
                s1 = 31
                s2 = 0
                s3 = l4
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = globals[28]
                s1 = 32
                s2 = 0
                s3 = l4
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l4
                s1 = globals[251]
                s2 = 31
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l6 = s0
                s0 = l4
                s1 = globals[251]
                s2 = 32
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                l3 = s0
                pc = 204; continue
            case 204:
                s0 = l3
                s1 = globals[251]
                s2 = 29
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = 2
                s1 = narrow32(s1 &+ s2)
                if s0 <= s1 { pc = 244; continue }
                s0 = globals[28]
                s1 = 32
                s2 = 0
                s3 = l3
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l3
                s1 = globals[251]
                s2 = 32
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                l3 = s0
                pc = 204; continue
            case 244:
                s0 = l8
                if s0 == 0 { pc = 270; continue }
                s0 = globals[28]
                s1 = 33
                s2 = 0
                s3 = globals[251]
                s4 = 29
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = 4
                s3 = narrow32(s3 &+ s4)
                s4 = l7
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 270; continue
            case 270:
                s0 = l0
                s1 = l1
                s2 = l6
                s3 = l2
                s2 = narrow32(s2 &- s3)
                s3 = l7
                s4 = 1
                s3 = narrow32(s3 &+ s4)
                try drawGlyphs(s0, s1, s2, s3)
                return
            default: throw Fault.game
            }
        }
    }

    func drawAttemptCount(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[108]
                if s0 > 0 { pc = 7; continue }
                return
            case 7:
                s0 = globals[167]
                s1 = globals[235]
                s0 = narrow32(s0 &- s1)
                s1 = 3
                s0 = narrow32(s0 &- s1)
                l1 = s0
                s0 = 0
                l2 = s0
                s0 = l0
                s1 = 260
                s1 = try localizedGlyphs(s1)
                s2 = 3
                s3 = l1
                try drawGlyphs(s0, s1, s2, s3)
                s0 = 3
                s1 = globals[234]
                s0 = narrow32(s0 &+ s1)
                l2 = s0
                s0 = l0
                s1 = globals[163]
                s1 = string(String(s1))
                s2 = l2
                s3 = l1
                try drawString(s0, s1, s2, s3)
                return
            default: throw Fault.game
            }
        }
    }

    func drawOfficePanel(_ a0: Int) throws {
        let l0 = a0
        var l10 = 0
        var l11 = 0
        var l12 = 0
        var l13 = 0
        var l2 = 0
        var l3 = 0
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
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[235]
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                l2 = s0
                s0 = globals[167]
                s1 = 111
                if s0 >= s1 { pc = 18; continue }
                s0 = 0
                pc = 45; continue
            case 18:
                s0 = globals[167]
                s1 = 161
                if s0 >= s1 { pc = 31; continue }
                s0 = 1
                pc = 45; continue
            case 31:
                s0 = globals[167]
                s1 = 221
                if s0 >= s1 { pc = 44; continue }
                s0 = 2
                pc = 45; continue
            case 44:
                s0 = 3
                pc = 45; continue
            case 45:
                globals[120] = s0
                s0 = globals[166]
                s1 = 121
                if s0 >= s1 { pc = 60; continue }
                s0 = -1
                pc = 87; continue
            case 60:
                s0 = globals[166]
                s1 = 133
                if s0 >= s1 { pc = 73; continue }
                s0 = 0
                pc = 87; continue
            case 73:
                s0 = globals[166]
                s1 = 180
                if s0 >= s1 { pc = 86; continue }
                s0 = 2
                pc = 87; continue
            case 86:
                s0 = 3
                pc = 87; continue
            case 87:
                globals[119] = s0
                s0 = 6
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = globals[119]
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &* s1)
                s1 = 6
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = globals[119]
                s0 = narrow32(s0 &+ s1)
                l3 = s0
                s0 = l2
                s1 = globals[120]
                s2 = 1
                s1 = narrow32(s1 &<< (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                s1 = 6
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = globals[120]
                s0 = narrow32(s0 &+ s1)
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s2 = globals[146]
                s2 = try object(s2).data.count
                s1 = narrow32(s1 &* s2)
                s2 = 6
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = globals[167]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = globals[251]
                s2 = 28
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = l4
                if s0 <= s1 { pc = 180; continue }
                s0 = 1
                pc = 181; continue
            case 180:
                s0 = 0
                pc = 181; continue
            case 181:
                l5 = s0
                s0 = l4
                s1 = l5
                if s1 == 0 { pc = 214; continue }
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s2 = globals[251]
                s3 = 38
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s2 = globals[120]
                s1 = narrow32(s1 &+ s2)
                pc = 215; continue
            case 214:
                s1 = 0
                pc = 215; continue
            case 215:
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = globals[166]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = l3
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                l6 = s0
                s0 = globals[167]
                s1 = globals[251]
                s2 = 28
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[251]
                s2 = 24
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = l4
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                l7 = s0
                s0 = l6
                s1 = globals[119]
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[117] = s0
                s0 = l7
                s1 = globals[120]
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = l2
                s0 = narrow32(s0 &+ s1)
                globals[118] = s0
                s0 = l6
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                globals[121] = s0
                s0 = l7
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[122] = s0
                s0 = l3
                s1 = 8
                s0 = narrow32(s0 &- s1)
                globals[123] = s0
                s0 = 0
                l8 = s0
                s0 = 0
                l9 = s0
                s0 = l0
                s1 = l6
                s2 = l7
                s3 = l3
                s4 = l4
                s5 = 3
                s6 = l2
                s7 = 1
                try drawMenuFrame(s0, s1, s2, s3, s4, s5, s6, s7)
                s0 = 0
                l12 = s0
                pc = 335; continue
            case 335:
                s0 = l12
                s1 = globals[147]
                if s0 >= s1 { pc = 376; continue }
                s0 = 0
                l13 = s0
                pc = 346; continue
            case 346:
                s0 = l13
                s1 = 6
                if s0 >= s1 { pc = 370; continue }
                s0 = globals[148]
                s1 = l13
                s0 = try element(s0, s1)
                s1 = l12
                s2 = 116
                try store(s0, s1, narrow8(s2))
                l13 = narrow32(l13 &+ (1))
                pc = 346; continue
            case 370:
                l12 = narrow32(l12 &+ (1))
                pc = 335; continue
            case 376:
                s0 = 0
                l12 = s0
                pc = 379; continue
            case 379:
                s0 = l12
                s1 = globals[146]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 614; continue }
                s0 = l12
                s0 = try toolLabelID(s0)
                s0 = narrow8(s0)
                l13 = s0
                s0 = globals[148]
                s1 = l8
                s0 = try element(s0, s1)
                s1 = l9
                s2 = l13
                try store(s0, s1, narrow8(s2))
                s0 = globals[117]
                s1 = l8
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s3 = globals[119]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l10 = s0
                s0 = globals[118]
                s1 = l9
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = globals[120]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l11 = s0
                s0 = l0
                s1 = 26
                s2 = 0
                s3 = l10
                s4 = l11
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 8
                s2 = globals[146]
                s3 = l12
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s2 = narrow8(s2)
                s3 = l10
                s4 = 2
                s3 = narrow32(s3 &+ s4)
                s4 = l11
                s5 = 2
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l13
                if s0 == s1 { pc = 522; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l13
                if s0 == s1 { pc = 522; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 2
                s0 = try element(s0, s1)
                s1 = l13
                if s0 != s1 { pc = 536; continue }
                pc = 522; continue
            case 522:
                s0 = l0
                s1 = 39
                s2 = 0
                s3 = l10
                s4 = l11
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 586; continue
            case 536:
                s0 = globals[146]
                s1 = l12
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[149]
                if s0 > s1 { pc = 571; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 13
                s2 = l13
                s2 = try toolIndex(s2)
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 586; continue }
                pc = 571; continue
            case 571:
                s0 = l0
                s1 = 41
                s2 = 0
                s3 = l10
                s4 = 2
                s3 = narrow32(s3 &+ s4)
                s4 = l11
                s5 = 2
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 586; continue
            case 586:
                s0 = l8
                s1 = 5
                if s0 < s1 { pc = 601; continue }
                l9 = narrow32(l9 &+ (1))
                s0 = 0
                l8 = s0
                pc = 604; continue
            case 601:
                l8 = narrow32(l8 &+ (1))
                pc = 604; continue
            case 604:
                s0 = l12
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l12 = s0
                pc = 379; continue
            case 614:
                s0 = l5
                if s0 == 0 { pc = 693; continue }
                s0 = globals[118]
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l9
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = globals[120]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l12 = s0
                s0 = l6
                s1 = l3
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s1 = globals[251]
                s2 = 38
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = globals[119]
                s0 = narrow32(s0 &- s1)
                l13 = s0
                s0 = l0
                s1 = globals[117]
                s2 = l12
                s3 = 1
                s4 = 4
                try drawActionIcon(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = l13
                s2 = l12
                s3 = 2
                s4 = 5
                try drawActionIcon(s0, s1, s2, s3, s4)
                pc = 693; continue
            case 693:
                s0 = globals[28]
                try drawCrewBalance(s0)
                s0 = globals[117]
                s1 = globals[115]
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s3 = globals[119]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[137] = s0
                s0 = globals[118]
                s1 = globals[116]
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = globals[120]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[138] = s0
                try updateOfficePanelSelection()
                return
            default: throw Fault.game
            }
        }
    }

    func updateOffice() throws {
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
                s0 = globals[151]
                s1 = -1
                if s0 == s1 { pc = 314; continue }
                s0 = globals[151]
                switch s0 {
                case 2: pc = 90
                case 9: pc = 84
                case 150: pc = 201
                case 151: pc = 167
                case 152: pc = 133
                case 153: pc = 101
                case 164: pc = 235
                case 165: pc = 267
                default: pc = 296
                }
                continue
            case 84:
                try showInsufficientFunds()
                pc = 296; continue
            case 90:
                s0 = 3
                s1 = -1
                s2 = 0
                s3 = 0
                s0 = try showTutorialHint(s0, s1, s2, s3)
                pc = 296; continue
            case 101:
                s0 = globals[107]
                s1 = 5
                s2 = 1
                try playSound(s0, s1, s2)
                s0 = 38
                s1 = 0
                s2 = 153
                s3 = 0
                s4 = values([126], "array")
                s5 = 141
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 296; continue
            case 133:
                s0 = globals[107]
                s1 = 4
                s2 = 1
                try playSound(s0, s1, s2)
                s0 = 31
                s1 = 0
                s2 = 152
                s3 = globals[152]
                s4 = values([126], "array")
                s5 = 140
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 296; continue
            case 167:
                s0 = globals[107]
                s1 = 4
                s2 = 1
                try playSound(s0, s1, s2)
                s0 = 11
                s1 = 0
                s2 = globals[151]
                s3 = globals[152]
                s4 = values([126], "array")
                s5 = 140
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 296; continue
            case 201:
                s0 = globals[107]
                s1 = 5
                s2 = 1
                try playSound(s0, s1, s2)
                s0 = 11
                s1 = 0
                s2 = globals[151]
                s3 = globals[152]
                s4 = values([126], "array")
                s5 = 140
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 296; continue
            case 235:
                s0 = globals[107]
                s1 = 5
                s2 = 1
                try playSound(s0, s1, s2)
                s0 = 15
                s1 = 0
                s2 = 164
                s3 = 0
                s4 = values([126], "array")
                s5 = 131
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 296; continue
            case 267:
                s0 = globals[107]
                s1 = 5
                s2 = 1
                try playSound(s0, s1, s2)
                s0 = 40
                s1 = 0
                s2 = 165
                s3 = 0
                s4 = values([126], "array")
                s5 = 132
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 296; continue
            case 296:
                s0 = globals[151]
                s1 = 2
                if s0 != s1 { pc = 309; continue }
                s0 = 9
                globals[151] = s0
                return
            case 309:
                s0 = -1
                globals[151] = s0
                return
            case 314:
                s0 = globals[89]
                if s0 != 0 { pc = 328; continue }
                s0 = globals[124]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[124] = s0
                pc = 328; continue
            case 328:
                s0 = globals[137]
                s1 = globals[135]
                if s0 != s1 { pc = 346; continue }
                s0 = globals[138]
                s1 = globals[136]
                if s0 == s1 { pc = 458; continue }
                pc = 346; continue
            case 346:
                s0 = globals[135]
                s1 = globals[137]
                s2 = globals[135]
                s1 = narrow32(s1 &- s2)
                s1 = absolute32(s1)
                s2 = 1
                if s1 != s2 { pc = 373; continue }
                s1 = globals[137]
                s2 = globals[135]
                s1 = narrow32(s1 &- s2)
                pc = 382; continue
            case 373:
                s1 = globals[137]
                s2 = globals[135]
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                pc = 382; continue
            case 382:
                s0 = narrow32(s0 &+ s1)
                globals[135] = s0
                s0 = globals[136]
                s1 = globals[138]
                s2 = globals[136]
                s1 = narrow32(s1 &- s2)
                s1 = absolute32(s1)
                s2 = 1
                if s1 != s2 { pc = 413; continue }
                s1 = globals[138]
                s2 = globals[136]
                s1 = narrow32(s1 &- s2)
                pc = 422; continue
            case 413:
                s1 = globals[138]
                s2 = globals[136]
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                pc = 422; continue
            case 422:
                s0 = narrow32(s0 &+ s1)
                globals[136] = s0
                s0 = globals[137]
                s1 = globals[135]
                if s0 != s1 { pc = 458; continue }
                s0 = globals[138]
                s1 = globals[136]
                if s0 != s1 { pc = 458; continue }
                s0 = globals[113]
                if s0 != 0 { pc = 454; continue }
                s0 = 1
                globals[109] = s0
                pc = 454; continue
            case 454:
                s0 = 1
                globals[111] = s0
                pc = 458; continue
            case 458:
                return
            default: throw Fault.game
            }
        }
    }

    func handleOfficeKey() throws {
        var l0 = 0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var s9 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[174]
                s1 = globals[126]
                s0 = actionForKey(s1)
                s1 = s0
                l0 = s1
                switch s0 {
                case 2: pc = 60
                case 3: pc = 67
                case 4: pc = 74
                case 5: pc = 81
                case 6, 7, 8, 9: pc = 987
                case 10: pc = 88
                default: pc = 987
                }
                continue
            case 60:
                s0 = 2
                try openOfficePanel(s0)
                pc = 1090; continue
            case 67:
                s0 = 3
                try openOfficePanel(s0)
                pc = 1090; continue
            case 74:
                s0 = 0
                try openOfficePanel(s0)
                pc = 1090; continue
            case 81:
                s0 = 1
                try openOfficePanel(s0)
                pc = 1090; continue
            case 88:
                s0 = globals[113]
                if s0 == 0 { pc = 579; continue }
                s0 = globals[148]
                s1 = globals[115]
                s0 = try element(s0, s1)
                s1 = globals[116]
                s0 = try element(s0, s1)
                l1 = s0
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l1
                if s0 == s1 { pc = 142; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l1
                if s0 == s1 { pc = 142; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 2
                s0 = try element(s0, s1)
                s1 = l1
                if s0 != s1 { pc = 222; continue }
                pc = 142; continue
            case 142:
                s0 = 0
                l2 = s0
                pc = 144; continue
            case 144:
                s0 = l2
                s1 = 3
                if s0 >= s1 { pc = 219; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l2
                s0 = try element(s0, s1)
                s1 = l1
                if s0 != s1 { pc = 213; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l2
                s2 = 116
                try store(s0, s1, narrow8(s2))
                s0 = globals[149]
                s1 = globals[146]
                s2 = l1
                s2 = try toolIndex(s2)
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                globals[149] = s0
                s0 = globals[125]
                s1 = s0
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                s2 = globals[146]
                s3 = l1
                s3 = try toolIndex(s3)
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .carriedWeight] = s1
                pc = 568; continue
            case 213:
                l2 = narrow32(l2 &+ (1))
                pc = 144; continue
            case 219:
                pc = 568; continue
            case 222:
                s0 = globals[146]
                s1 = l1
                s1 = try toolIndex(s1)
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[149]
                if s0 <= s1 { pc = 309; continue }
                s0 = 0
                s1 = 0
                s2 = 181
                s3 = 2
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = globals[146]
                s9 = l1
                s9 = try toolIndex(s9)
                s8 = try element(s8, s9)
                s9 = 0
                s8 = try element(s8, s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = globals[149]
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 999999
                globals[126] = s0
                s0 = 1
                globals[112] = s0
                s0 = 1
                globals[111] = s0
                return
            case 309:
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 13
                s2 = l1
                s2 = try toolIndex(s2)
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 364; continue }
                s0 = 0
                s1 = 0
                s2 = 182
                s3 = 0
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 999999
                globals[126] = s0
                s0 = 1
                globals[112] = s0
                s0 = 1
                globals[111] = s0
                return
            case 364:
                s0 = globals[44]
                s1 = globals[153]
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[125]
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                s0 = narrow32(s0 &- s1)
                l2 = s0
                s0 = globals[146]
                s1 = l1
                s1 = try toolIndex(s1)
                s0 = try element(s0, s1)
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l2
                if s0 <= s1 { pc = 491; continue }
                s0 = 0
                s1 = 0
                s2 = l2
                if s2 != 0 { pc = 407; continue }
                s2 = 188
                pc = 410; continue
            case 407:
                s2 = 187
                pc = 410; continue
            case 410:
                s3 = 3
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = globals[146]
                s9 = l1
                s9 = try toolIndex(s9)
                s8 = try element(s8, s9)
                s9 = 1
                s8 = try element(s8, s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Short")
                s7 = s6
                s8 = 41
                s9 = globals[153]
                s8 = narrow32(s8 &+ s9)
                s8 = narrow16(s8)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 2
                s6 = make("Integer")
                s7 = s6
                s8 = l2
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 999999
                globals[126] = s0
                s0 = 1
                globals[112] = s0
                s0 = 1
                globals[111] = s0
                return
            case 491:
                s0 = 0
                l3 = s0
                pc = 493; continue
            case 493:
                s0 = l3
                s1 = 3
                if s0 >= s1 { pc = 568; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 116
                if s0 != s1 { pc = 562; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l3
                s2 = l1
                try store(s0, s1, narrow8(s2))
                s0 = globals[149]
                s1 = globals[146]
                s2 = l1
                s2 = try toolIndex(s2)
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                globals[149] = s0
                s0 = globals[125]
                s1 = s0
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                s2 = globals[146]
                s3 = l1
                s3 = try toolIndex(s3)
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .carriedWeight] = s1
                pc = 568; continue
            case 562:
                l3 = narrow32(l3 &+ (1))
                pc = 493; continue
            case 568:
                s0 = 1
                globals[112] = s0
                s0 = 1
                globals[111] = s0
                pc = 1090; continue
            case 579:
                s0 = globals[139]
                switch s0 {
                case 0: pc = 632
                case 1: pc = 744
                case 2: pc = 900
                case 3, 4, 5, 6: pc = 757
                case 7: pc = 849
                case 8: pc = 974
                default: pc = 984
                }
                continue
            case 632:
                s0 = 4
                s0 = try array(s0, "array")
                l1 = s0
                s0 = 0
                l2 = s0
                s0 = globals[143]
                s0 = try object(s0).data.isEmpty ? 1 : 0
                if s0 != 0 { pc = 656; continue }
                s0 = l1
                s1 = 0
                l2 = narrow32(l2 &+ (1))
                s2 = 220
                try store(s0, s1, narrow16(s2))
                pc = 656; continue
            case 656:
                s0 = l1
                s1 = l2
                l2 = narrow32(l2 &+ (1))
                s2 = 217
                try store(s0, s1, narrow16(s2))
                s0 = mission.remainingFee
                if s0 <= 0 { pc = 680; continue }
                s0 = l1
                s1 = l2
                l2 = narrow32(l2 &+ (1))
                s2 = 218
                try store(s0, s1, narrow16(s2))
                pc = 680; continue
            case 680:
                s0 = globals[145]
                s1 = 6
                if s0 > s1 { pc = 695; continue }
                s0 = globals[145]
                s1 = 5
                if s0 != s1 { pc = 704; continue }
                pc = 695; continue
            case 695:
                s0 = l1
                s1 = l2
                l2 = narrow32(l2 &+ (1))
                s2 = 219
                try store(s0, s1, narrow16(s2))
                pc = 704; continue
            case 704:
                s0 = l2
                s0 = try array(s0, "array")
                l3 = s0
                s0 = l1
                s1 = 0
                s2 = l3
                s3 = 0
                s4 = l2
                try copyArray(s0, from: s1, to: s2, at: s3, count: s4)
                s0 = 6
                s1 = values([13, 0], "[B")
                s2 = l3
                s3 = 136
                s3 = try localizedGlyphs(s3)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                pc = 1090; continue
            case 744:
                s0 = globals[174]
                s0 = 1
                globals[168] = s0
                pc = 1090; continue
            case 757:
                s0 = globals[125]
                s0 = try object(s0)[crew: .id] ?? 0
                globals[153] = s0
                s0 = mission.crew.members
                s1 = globals[125]
                s0 = try containsItem(s0, s1)
                if s0 == 0 { pc = 801; continue }
                s0 = values([125, 122, 123], "array")
                l4 = s0
                pc = 816; continue
            case 801:
                s0 = values([124, 122], "array")
                l4 = s0
                pc = 816; continue
            case 816:
                s0 = 2
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = globals[153]
                try store(s2, s3, narrow8(s4))
                s2 = l4
                s3 = 41
                s4 = globals[153]
                s3 = narrow32(s3 &+ s4)
                s3 = narrow16(s3)
                s3 = try localizedGlyphs(s3)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                pc = 1090; continue
            case 849:
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                if s0 != 0 { pc = 887; continue }
                s0 = globals[145]
                s1 = 1
                if s0 != s1 { pc = 887; continue }
                s0 = 33
                s1 = 0
                s2 = 149
                s3 = 0
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 887:
                s0 = 2
                globals[168] = s0
                s0 = globals[174]
                pc = 1090; continue
            case 900:
                s0 = 0
                globals[153] = s0
                s0 = globals[145]
                s1 = 6
                if s0 >= s1 { pc = 935; continue }
                s0 = 0
                s1 = 0
                s2 = 183
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 1090; continue
            case 935:
                s0 = 2
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = globals[153]
                try store(s2, s3, narrow8(s4))
                s2 = values([125, 122], "array")
                s3 = 41
                s3 = try localizedGlyphs(s3)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                pc = 1090; continue
            case 974:
                s0 = 999999
                globals[126] = s0
                try showSystemMenu()
                return
            case 984:
                pc = 1090; continue
            case 987:
                s0 = l0
                s1 = 12
                if s0 != s1 { pc = 1011; continue }
                s0 = globals[113]
                if s0 == 0 { pc = 1005; continue }
                try closeOfficePanel()
                pc = 1077; continue
            case 1005:
                try showSystemMenu()
                pc = 1077; continue
            case 1011:
                s0 = l0
                s1 = 13
                if s0 != s1 { pc = 1077; continue }
                s0 = globals[113]
                if s0 == 0 { pc = 1047; continue }
                s0 = globals[148]
                s1 = globals[115]
                s0 = try element(s0, s1)
                s1 = globals[116]
                s0 = try element(s0, s1)
                s0 = try toolIndex(s0)
                try showToolMenu(s0)
                s0 = 999999
                globals[126] = s0
                return
            case 1047:
                s0 = globals[171]
                if s0 != 0 { pc = 1057; continue }
                s0 = 1
                pc = 1058; continue
            case 1057:
                s0 = 0
                pc = 1058; continue
            case 1058:
                globals[171] = s0
                s0 = globals[171]
                if s0 != 0 { pc = 1074; continue }
                s0 = 0
                globals[157] = s0
                pc = 1077; continue
            case 1074:
                try updateOfficeHint()
                pc = 1077; continue
            case 1077:
                s0 = l0
                if s0 != 0 { pc = 1090; continue }
                s0 = globals[113]
                if s0 == 0 { pc = 1090; continue }
                try closeOfficePanel()
                pc = 1090; continue
            case 1090:
                s0 = 999999
                globals[126] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func closeOfficePanel() throws {
        var l0 = 0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                globals[157] = s0
                s0 = 0
                globals[113] = s0
                s0 = 1
                globals[109] = s0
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
                s0 = 0
                l0 = s0
                s0 = 0
                l1 = s0
                pc = 40; continue
            case 40:
                s0 = l1
                s1 = globals[164]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 85; continue }
                s0 = globals[164]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 116
                if s0 == s1 { pc = 79; continue }
                s0 = globals[164]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = globals[125]
                s1 = try object(s1)[crew: .equipment] ?? 0
                s2 = l1
                s1 = try element(s1, s2)
                if s0 == s1 { pc = 79; continue }
                s0 = 1
                l0 = s0
                pc = 85; continue
            case 79:
                l1 = narrow32(l1 &+ (1))
                pc = 40; continue
            case 85:
                s0 = l0
                if s0 == 0 { pc = 95; continue }
                s0 = globals[125]
                try clearCrewRoute(s0)
                pc = 95; continue
            case 95:
                return
            default: throw Fault.game
            }
        }
    }

    func showInsufficientFunds() throws {
        var l0 = 0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var s0 = 0
        var s1 = 0
        var s10 = 0
        var s11 = 0
        var s12 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var s9 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[107]
                s1 = 3
                s2 = -1
                try playSound(s0, s1, s2)
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 0
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l0 = s1
                s1 = 60
                s0 = narrow32(s0 / (try divisor(s1)))
                l1 = s0
                s0 = l0
                s1 = l1
                s2 = 60
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = 10
                s0 = narrow32(s0 / (try divisor(s1)))
                l2 = s0
                s0 = l0
                s1 = l1
                s2 = 60
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = l2
                s2 = 10
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                l3 = s0
                s0 = globals[145]
                s1 = 7
                if s0 >= s1 { pc = 134; continue }
                s0 = 41
                s1 = values([5, 5], "[B")
                s2 = globals[43]
                s3 = globals[145]
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s2 = try element(s2, s3)
                s3 = 25
                s2 = try element(s2, s3)
                s3 = 3
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = l1
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = l2
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 2
                s6 = make("Integer")
                s7 = s6
                s8 = l3
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 133
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 134:
                s0 = 41
                s1 = values([5, 5], "[B")
                s2 = globals[43]
                s3 = globals[145]
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s2 = try element(s2, s3)
                s3 = 25
                s2 = try element(s2, s3)
                s3 = 3
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = l1
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = l2
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 2
                s6 = make("Integer")
                s7 = s6
                s8 = l3
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 134
                s6 = 1
                s6 = try array(s6, "array")
                s7 = s6
                s8 = 0
                s9 = make("Integer")
                s10 = s9
                s11 = globals[145]
                s12 = 6
                s11 = narrow32(s11 &- s12)
                try object(s10).number = s11
                try store(s7, s8, s9)
                try showMessageWithCaption(s0, s1, s2, s3, s4, s5, s6)
                return
            default: throw Fault.game
            }
        }
    }

    func openOfficePanel(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[113]
                if s0 == 0 { pc = 200; continue }
                s0 = l0
                switch s0 {
                case 0: pc = 36
                case 1: pc = 57
                case 2: pc = 80
                case 3: pc = 105
                default: pc = 126
                }
                continue
            case 36:
                s0 = globals[115]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[115] = s0
                s0 = globals[115]
                if s0 >= 0 { pc = 126; continue }
                s0 = 5
                globals[115] = s0
                pc = 126; continue
            case 57:
                s0 = globals[115]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[115] = s0
                s0 = globals[115]
                s1 = 6
                if s0 < s1 { pc = 126; continue }
                s0 = 0
                globals[115] = s0
                pc = 126; continue
            case 80:
                s0 = globals[116]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[116] = s0
                s0 = globals[116]
                if s0 >= 0 { pc = 126; continue }
                s0 = globals[147]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[116] = s0
                pc = 126; continue
            case 105:
                s0 = globals[116]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[116] = s0
                s0 = globals[116]
                s1 = globals[147]
                if s0 < s1 { pc = 126; continue }
                s0 = 0
                globals[116] = s0
                pc = 126; continue
            case 126:
                s0 = globals[117]
                s1 = globals[115]
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s3 = globals[119]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[137] = s0
                s0 = globals[118]
                s1 = globals[116]
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = globals[120]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[138] = s0
                try updateOfficePanelSelection()
                pc = 500; continue
            case 200:
                s0 = globals[133]
                s1 = globals[139]
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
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
                s0 = globals[139]
                switch s0 {
                case 2: pc = 272
                case 3: pc = 283
                case 4: pc = 338
                case 5: pc = 393
                case 6: pc = 448
                default: pc = 500
                }
                continue
            case 272:
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                globals[125] = s0
                pc = 500; continue
            case 283:
                s0 = globals[143]
                s1 = globals[142]
                s2 = 1
                s1 = try element(s1, s2)
                s0 = try containsItem(s0, s1)
                if s0 != 0 { pc = 312; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 7
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 327; continue }
                pc = 312; continue
            case 312:
                s0 = globals[134]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
                globals[139] = s0
                s0 = l0
                try openOfficePanel(s0)
                return
            case 327:
                s0 = globals[142]
                s1 = 1
                s0 = try element(s0, s1)
                globals[125] = s0
                pc = 500; continue
            case 338:
                s0 = globals[143]
                s1 = globals[142]
                s2 = 2
                s1 = try element(s1, s2)
                s0 = try containsItem(s0, s1)
                if s0 != 0 { pc = 367; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 8
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 382; continue }
                pc = 367; continue
            case 367:
                s0 = globals[134]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
                globals[139] = s0
                s0 = l0
                try openOfficePanel(s0)
                return
            case 382:
                s0 = globals[142]
                s1 = 2
                s0 = try element(s0, s1)
                globals[125] = s0
                pc = 500; continue
            case 393:
                s0 = globals[143]
                s1 = globals[142]
                s2 = 3
                s1 = try element(s1, s2)
                s0 = try containsItem(s0, s1)
                if s0 != 0 { pc = 422; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 9
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 437; continue }
                pc = 422; continue
            case 422:
                s0 = globals[134]
                s1 = 2
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
                globals[139] = s0
                s0 = l0
                try openOfficePanel(s0)
                return
            case 437:
                s0 = globals[142]
                s1 = 3
                s0 = try element(s0, s1)
                globals[125] = s0
                pc = 500; continue
            case 448:
                s0 = globals[143]
                s1 = globals[142]
                s2 = 4
                s1 = try element(s1, s2)
                s0 = try containsItem(s0, s1)
                if s0 != 0 { pc = 477; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 10
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 492; continue }
                pc = 477; continue
            case 477:
                s0 = globals[134]
                s1 = 3
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
                globals[139] = s0
                s0 = l0
                try openOfficePanel(s0)
                return
            case 492:
                s0 = globals[142]
                s1 = 4
                s0 = try element(s0, s1)
                globals[125] = s0
                pc = 500; continue
            case 500:
                s0 = globals[113]
                if s0 != 0 { pc = 517; continue }
                s0 = 0
                globals[171] = s0
                s0 = 0
                globals[157] = s0
                try updateOfficeHint()
                pc = 517; continue
            case 517:
                return
            default: throw Fault.game
            }
        }
    }

    func updateOfficePanelSelection() throws {
        var l0 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[148]
                s1 = globals[115]
                s0 = try element(s0, s1)
                s1 = globals[116]
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 124; continue }
                s0 = 263
                s1 = 3
                s1 = try array(s1, "array")
                s2 = s1
                s3 = 0
                s4 = make("Short")
                s5 = s4
                s6 = globals[148]
                s7 = globals[115]
                s6 = try element(s6, s7)
                s7 = globals[116]
                s6 = try element(s6, s7)
                s6 = narrow16(s6)
                try object(s5).number = s6
                try store(s2, s3, s4)
                s2 = s1
                s3 = 1
                s4 = globals[146]
                s5 = globals[148]
                s6 = globals[115]
                s5 = try element(s5, s6)
                s6 = globals[116]
                s5 = try element(s5, s6)
                s5 = try toolIndex(s5)
                s4 = try element(s4, s5)
                s5 = 0
                s4 = try element(s4, s5)
                s4 = string(String(s4))
                try store(s2, s3, s4)
                s2 = s1
                s3 = 2
                s4 = globals[146]
                s5 = globals[148]
                s6 = globals[115]
                s5 = try element(s5, s6)
                s6 = globals[116]
                s5 = try element(s5, s6)
                s5 = try toolIndex(s5)
                s4 = try element(s4, s5)
                s5 = 1
                s4 = try element(s4, s5)
                s4 = string(String(s4))
                try store(s2, s3, s4)
                s0 = try formatLocalizedGlyphs(s0, s1)
                l0 = s0
                s0 = 0
                globals[124] = s0
                s0 = l0
                s1 = globals[121]
                s2 = globals[122]
                s3 = globals[123]
                s4 = -2
                try setScrollingMessage(s0, s1, s2, s3, s4)
                s0 = globals[121]
                globals[162] = s0
                pc = 124; continue
            case 124:
                return
            default: throw Fault.game
            }
        }
    }

    func updateOfficeHint() throws {
        var l0 = 0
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
                globals[114] = s0
                s0 = values([0], "array")
                l0 = s0
                s0 = globals[113]
                if s0 != 0 { pc = 112; continue }
                s0 = 0
                globals[154] = s0
                s0 = globals[167]
                s1 = globals[235]
                s0 = narrow32(s0 &- s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                globals[155] = s0
                s0 = globals[166]
                globals[156] = s0
                s0 = globals[249]
                s1 = globals[139]
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s0 = narrow16(s0)
                s0 = try localizedGlyphs(s0)
                l0 = s0
                s0 = globals[170]
                s1 = 7
                s2 = globals[139]
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 78; continue }
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 78; continue }
                s0 = 1
                pc = 79; continue
            case 78:
                s0 = 0
                pc = 79; continue
            case 79:
                globals[114] = s0
                s0 = globals[171]
                if s0 == 0 { pc = 112; continue }
                s0 = globals[114]
                if s0 == 0 { pc = 112; continue }
                s0 = globals[170]
                s1 = 7
                s2 = globals[139]
                s1 = narrow32(s1 &+ s2)
                s2 = 1
                try store(s0, s1, narrow8(s2))
                saveOptions()
                s0 = 0
                globals[114] = s0
                pc = 112; continue
            case 112:
                s0 = l0
                if s0 == 0 { pc = 130; continue }
                s0 = l0
                s1 = globals[154]
                s2 = globals[155]
                s3 = globals[156]
                s4 = 1
                try setScrollingMessage(s0, s1, s2, s3, s4)
                pc = 130; continue
            case 130:
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func handleOfficeMenuSelection() throws -> Int {
        var l0 = 0
        var l1 = 0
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
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var s9 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 999999
                globals[126] = s0
                s0 = 1
                globals[109] = s0
                s0 = globals[113]
                if s0 == 0 { pc = 20; continue }
                s0 = 1
                globals[112] = s0
                pc = 20; continue
            case 20:
                s0 = globals[218]
                if s0 != 0 { pc = 28; continue }
                s0 = 0
                return s0
            case 28:
                s0 = globals[218]
                l0 = s0
                s0 = 0
                l1 = s0
                s0 = l0
                s0 = isType(s0, "Short")
                if s0 == 0 { pc = 49; continue }
                s0 = l0
                s0 = try object(s0).number
                l1 = s0
                pc = 49; continue
            case 49:
                s0 = globals[217]
                switch s0 {
                case 2: pc = 822
                case 3: pc = 1446
                case 4: pc = 1515
                case 5, 7, 8, 9, 10, 12, 16, 17, 18, 21, 22, 23, 24, 27, 36, 37, 39: pc = 1950
                case 6: pc = 537
                case 11, 31: pc = 1130
                case 13: pc = 1324
                case 14: pc = 1335
                case 15: pc = 1426
                case 19: pc = 1414
                case 20: pc = 1571
                case 25: pc = 1668
                case 26: pc = 1773
                case 28: pc = 1684
                case 29: pc = 414
                case 30: pc = 292
                case 32: pc = 1116
                case 33: pc = 280
                case 34: pc = 1934
                case 35: pc = 1329
                case 38: pc = 1125
                case 40: pc = 1438
                case 41: pc = 260
                case 42: pc = 232
                default: pc = 1950
                }
                continue
            case 232:
                s0 = globals[107]
                s0 = try selectedSoundIndex(in: s0)
                if s0 == 0 { pc = 1950; continue }
                s0 = globals[151]
                s1 = 9
                if s0 == s1 { pc = 1950; continue }
                s0 = globals[107]
                s1 = 0
                s2 = -1
                try playSound(s0, s1, s2)
                pc = 1950; continue
            case 260:
                s0 = globals[107]
                s0 = try selectedSoundIndex(in: s0)
                if s0 == 0 { pc = 1950; continue }
                s0 = globals[107]
                s1 = 0
                s2 = -1
                try playSound(s0, s1, s2)
                pc = 1950; continue
            case 280:
                s0 = 2
                globals[168] = s0
                s0 = globals[174]
                s0 = 1
                return s0
            case 292:
                s0 = l0
                s1 = 126
                s1 = string(String(s1))
                s0 = equal(s0, s1) ? 1 : 0
                if s0 == 0 { pc = 1950; continue }
                s0 = globals[125]
                s0 = try object(s0)[crew: .loot] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 1000
                s0 = narrow32(s0 &* s1)
                l2 = s0
                s0 = globals[149]
                s1 = l2
                if s0 < s1 { pc = 365; continue }
                s0 = globals[143]
                s1 = globals[125]
                s0 = try removeItem(s0, s1)
                s0 = globals[125]
                try clearCrewLoot(s0)
                s0 = globals[125]
                s1 = 0
                try clearCrewEquipment(s0, s1)
                s0 = globals[125]
                s1 = 0
                try object(s0)[crew: .carriedWeight] = s1
                s0 = globals[149]
                s1 = l2
                s0 = narrow32(s0 &- s1)
                globals[149] = s0
                pc = 1950; continue
            case 365:
                s0 = 0
                s1 = 0
                s2 = 181
                s3 = 2
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = l2
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = globals[149]
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 414:
                s0 = l0
                s0 = try parseSignedByte(s0)
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 424; continue
            case 424:
                s0 = l3
                s1 = globals[143]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 534; continue }
                s0 = globals[143]
                s1 = l3
                s0 = try element(s0, s1)
                l4 = s0
                s0 = l2
                s1 = l3
                if s0 != s1 { pc = 528; continue }
                s0 = l4
                globals[125] = s0
                s0 = 30
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = l4
                s4 = try object(s4)[crew: .id] ?? 0
                try store(s2, s3, narrow8(s4))
                s2 = 178
                s3 = 1
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = l4
                s8 = try object(s8)[crew: .loot] ?? 0
                s9 = 0
                s8 = try element(s8, s9)
                s9 = 1000
                s8 = narrow32(s8 &* s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126, 127], "array")
                s5 = 41
                s6 = l4
                s6 = try object(s6)[crew: .id] ?? 0
                s5 = narrow32(s5 &+ s6)
                s5 = narrow16(s5)
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 528:
                l3 = narrow32(l3 &+ (1))
                pc = 424; continue
            case 534:
                pc = 1950; continue
            case 537:
                s0 = l1
                switch s0 {
                case 217: pc = 572
                case 218: pc = 577
                case 219: pc = 637
                case 220: pc = 568
                default: pc = 819
                }
                continue
            case 568:
                s0 = try showHiredCrewMenu()
                return s0
            case 572:
                try showInsufficientFunds()
                s0 = 1
                return s0
            case 577:
                s0 = mission.remainingFee
                if s0 <= 0 { pc = 819; continue }
                s0 = 28
                s1 = values([5, 5], "[B")
                s2 = 177
                s3 = 1
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = mission.remainingFee
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126, 127], "array")
                s5 = 189
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 637:
                s0 = 0
                l3 = s0
                s0 = 0
                l4 = s0
                s0 = 1
                l5 = s0
                pc = 645; continue
            case 645:
                s0 = l5
                s1 = 6
                if s0 >= s1 { pc = 682; continue }
                s0 = mission.availableLoot
                s1 = l5
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 664; continue }
                l3 = narrow32(l3 &+ (1))
                pc = 664; continue
            case 664:
                s0 = mission.requiredLoot
                s1 = l5
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 676; continue }
                s0 = 1
                l4 = s0
                pc = 676; continue
            case 676:
                l5 = narrow32(l5 &+ (1))
                pc = 645; continue
            case 682:
                s0 = mission.requiredLoot
                s1 = 6
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 694; continue }
                s0 = 1
                l4 = s0
                pc = 694; continue
            case 694:
                s0 = 2
                s1 = l3
                s0 = narrow32(s0 &+ s1)
                s0 = try array(s0, "array")
                s1 = s0
                l5 = s1
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = mission.availableLoot
                s5 = 0
                s4 = try element(s4, s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = 1
                s2 = make("Short")
                s3 = s2
                s4 = l4
                if s4 == 0 { pc = 735; continue }
                s4 = 175
                pc = 738; continue
            case 735:
                s4 = 176
                pc = 738; continue
            case 738:
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = 2
                l3 = s0
                s0 = 1
                l6 = s0
                pc = 747; continue
            case 747:
                s0 = l6
                s1 = 6
                if s0 >= s1 { pc = 790; continue }
                s0 = mission.availableLoot
                s1 = l6
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 784; continue }
                s0 = l5
                s1 = l3
                s2 = make("Short")
                s3 = s2
                s4 = 235
                s5 = l6
                s4 = narrow32(s4 &+ s5)
                s4 = narrow16(s4)
                try object(s3).number = s4
                try store(s0, s1, s2)
                l3 = narrow32(l3 &+ (1))
                pc = 784; continue
            case 784:
                l6 = narrow32(l6 &+ (1))
                pc = 747; continue
            case 790:
                s0 = 25
                s1 = 0
                s2 = 174
                s3 = l5
                s4 = values([126, 127], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 819:
                pc = 1950; continue
            case 822:
                s0 = globals[142]
                s1 = globals[153]
                s0 = try element(s0, s1)
                l3 = s0
                s0 = l1
                switch s0 {
                case 122: pc = 919
                case 123: pc = 860
                case 124: pc = 1033
                case 125: pc = 880
                default: pc = 1113
                }
                continue
            case 860:
                s0 = l3
                try clearCrewRoute(s0)
                s0 = l3
                s1 = 1
                try clearCrewEquipment(s0, s1)
                s0 = mission.crew.members
                s1 = l3
                s0 = try removeItem(s0, s1)
                pc = 1950; continue
            case 880:
                s0 = 1
                globals[113] = s0
                s0 = 1
                globals[112] = s0
                s0 = 0
                globals[171] = s0
                s0 = 0
                globals[115] = s0
                s0 = 0
                globals[116] = s0
                s0 = l3
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 0
                s2 = globals[164]
                s3 = 0
                s4 = globals[164]
                s4 = try object(s4).data.count
                try copyArray(s0, from: s1, to: s2, at: s3, count: s4)
                pc = 1950; continue
            case 919:
                s0 = 0
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = l3
                s4 = try object(s4)[crew: .id] ?? 0
                try store(s2, s3, narrow8(s4))
                s2 = l3
                s2 = try object(s2)[crew: .id] ?? 0
                if s2 != 0 { pc = 947; continue }
                s2 = 147
                pc = 950; continue
            case 947:
                s2 = 148
                pc = 950; continue
            case 950:
                s3 = 3
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = globals[44]
                s9 = l3
                s9 = try object(s9)[crew: .id] ?? 0
                s8 = try element(s8, s9)
                s9 = 0
                s8 = try element(s8, s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = globals[44]
                s9 = l3
                s9 = try object(s9)[crew: .id] ?? 0
                s8 = try element(s8, s9)
                s9 = 1
                s8 = try element(s8, s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 2
                s6 = make("Short")
                s7 = s6
                s8 = l3
                s8 = try object(s8)[crew: .id] ?? 0
                s9 = 99
                s8 = narrow32(s8 &+ s9)
                s8 = narrow16(s8)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 41
                s6 = l3
                s6 = try object(s6)[crew: .id] ?? 0
                s5 = narrow32(s5 &+ s6)
                s5 = narrow16(s5)
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 1033:
                s0 = mission.crew.members
                s1 = globals[142]
                s2 = globals[153]
                s1 = try element(s1, s2)
                try appendItem(s0, s1)
                s0 = globals[142]
                s1 = globals[153]
                s0 = try element(s0, s1)
                try resetCrewRoute(s0)
                s0 = 1
                globals[113] = s0
                s0 = 0
                globals[171] = s0
                s0 = 1
                globals[112] = s0
                s0 = 0
                globals[115] = s0
                s0 = 0
                globals[116] = s0
                s0 = 36
                globals[137] = s0
                s0 = 56
                globals[138] = s0
                s0 = l3
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = 0
                s2 = globals[164]
                s3 = 0
                s4 = globals[164]
                s4 = try object(s4).data.count
                try copyArray(s0, from: s1, to: s2, at: s3, count: s4)
                s0 = 5
                s1 = 5
                s2 = l3
                s2 = try object(s2)[crew: .id] ?? 0
                s3 = 0
                s0 = try showTutorialHint(s0, s1, s2, s3)
                return s0
            case 1113:
                pc = 1950; continue
            case 1116:
                s0 = 0
                globals[130] = s0
                try openHighScores()
                s0 = 1
                return s0
            case 1125:
                try showMissionRetryMenu()
                s0 = 1
                return s0
            case 1130:
                s0 = globals[143]
                s0 = try object(s0).data.count
                s1 = globals[144]
                s1 = try object(s1).data.count
                if s0 > s1 { pc = 1151; continue }
                try showMissionRetryMenu()
                pc = 1322; continue
            case 1151:
                s0 = make("Short")
                s1 = s0
                s2 = 160
                try object(s1).number = s2
                l4 = s0
                s0 = make("Short")
                s1 = s0
                s2 = 161
                try object(s1).number = s2
                l5 = s0
                s0 = globals[143]
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &<< (s1 & 31))
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = try array(s0, "array")
                l6 = s0
                s0 = 0
                l7 = s0
                s0 = 0
                l8 = s0
                pc = 1196; continue
            case 1196:
                s0 = l8
                s1 = l6
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 1281; continue }
                s0 = l6
                s1 = l8
                s2 = make("Short")
                s3 = s2
                s4 = globals[143]
                s5 = l7
                l7 = narrow32(l7 &+ (1))
                s4 = try element(s4, s5)
                s4 = try object(s4)[crew: .id] ?? 0
                s5 = 41
                s4 = narrow32(s4 &+ s5)
                s4 = narrow16(s4)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l8
                s1 = l6
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &- s2)
                if s0 == s1 { pc = 1256; continue }
                s0 = l6
                s1 = l8
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = l4
                try store(s0, s1, s2)
                pc = 1256; continue
            case 1256:
                s0 = l8
                s1 = l6
                s1 = try object(s1).data.count
                s2 = 3
                s1 = narrow32(s1 &- s2)
                if s0 != s1 { pc = 1275; continue }
                s0 = l6
                s1 = l8
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = l5
                try store(s0, s1, s2)
                pc = 1275; continue
            case 1275:
                l8 = narrow32(l8 &+ (2))
                pc = 1196; continue
            case 1281:
                s0 = globals[107]
                s1 = 4
                s2 = 1
                try playSound(s0, s1, s2)
                s0 = 13
                s1 = values([48, 0], "[B")
                s2 = 159
                s3 = l6
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 1322; continue
            case 1322:
                s0 = 1
                return s0
            case 1324:
                try showMissionRetryMenu()
                s0 = 1
                return s0
            case 1329:
                try restoreMissionSetup()
                pc = 1950; continue
            case 1335:
                s0 = l1
                s1 = 192
                if s0 != s1 { pc = 1347; continue }
                try advanceCampaign()
                s0 = 1
                return s0
            case 1347:
                s0 = l1
                s1 = 191
                if s0 != s1 { pc = 1950; continue }
                s0 = globals[108]
                if s0 <= 0 { pc = 1409; continue }
                s0 = 35
                s1 = 0
                s2 = 158
                s3 = 1
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = globals[163]
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 191
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = globals[163]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow8(s0)
                globals[163] = s0
                pc = 1412; continue
            case 1409:
                try restoreMissionSetup()
                pc = 1412; continue
            case 1412:
                s0 = 1
                return s0
            case 1414:
                s0 = l1
                s1 = 199
                if s0 != s1 { pc = 1424; continue }
                try leaveScoreEntry()
                pc = 1424; continue
            case 1424:
                s0 = 1
                return s0
            case 1426:
                deleteCampaignSave()
                s0 = 0
                globals[130] = s0
                try openHighScores()
                s0 = 1
                return s0
            case 1438:
                deleteCampaignSave()
                try leaveScoreEntry()
                s0 = 1
                return s0
            case 1446:
                s0 = l1
                switch s0 {
                case 190: pc = 1480
                case 199: pc = 1507
                case 209: pc = 1486
                default: pc = 1513
                }
                continue
            case 1480:
                try showSoundSettings()
                pc = 1513; continue
            case 1486:
                s0 = 0
                s1 = 0
                s2 = 8
                s3 = 0
                s4 = values([126], "array")
                s5 = MessageID.helpPrompt.rawValue
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 1507:
                saveMission()
                try leaveScoreEntry()
                pc = 1513; continue
            case 1513:
                s0 = 1
                return s0
            case 1515:
                try applySoundSettings()
                s0 = globals[86]
                s1 = globals[170]
                s2 = 0
                s1 = try element(s1, s2)
                if s0 == s1 { pc = 1560; continue }
                s0 = globals[170]
                s1 = 0
                s0 = try element(s0, s1)
                globals[86] = s0
                s0 = globals[86]
                if s0 == 0 { pc = 1554; continue }
                s0 = globals[107]
                s1 = 0
                s2 = -1
                try playSound(s0, s1, s2)
                pc = 1560; continue
            case 1554:
                s0 = globals[107]
                try stopSound(s0)
                pc = 1560; continue
            case 1560:
                s0 = globals[170]
                s1 = 1
                s0 = try element(s0, s1)
                globals[85] = s0
                pc = 1950; continue
            case 1571:
                s0 = l1
                s1 = 228
                s0 = narrow32(s0 &- s1)
                globals[128] = s0
                s0 = 26
                s1 = values([5, 5], "[B")
                s2 = l1
                s3 = 234
                if s2 != s3 { pc = 1605; continue }
                s2 = 180
                pc = 1608; continue
            case 1605:
                s2 = 179
                pc = 1608; continue
            case 1608:
                s3 = 2
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Short")
                s7 = s6
                s8 = 221
                s9 = globals[128]
                s8 = narrow32(s8 &+ s9)
                s8 = narrow16(s8)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = mission.requiredLoot
                s9 = globals[128]
                s8 = try element(s8, s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126, 127], "array")
                s5 = 189
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 1668:
                s0 = l0
                s1 = 126
                s1 = string(String(s1))
                s0 = equal(s0, s1) ? 1 : 0
                if s0 == 0 { pc = 1950; continue }
                s0 = try showInformationPrice()
                return s0
            case 1684:
                s0 = l0
                s1 = 126
                s1 = string(String(s1))
                s0 = equal(s0, s1) ? 1 : 0
                if s0 == 0 { pc = 1950; continue }
                s0 = globals[149]
                s1 = mission.remainingFee
                if s0 < s1 { pc = 1722; continue }
                s0 = globals[149]
                s1 = mission.remainingFee
                s0 = narrow32(s0 &- s1)
                globals[149] = s0
                s0 = 0
                mission.remainingFee = s0
                pc = 1950; continue
            case 1722:
                s0 = 0
                s1 = 0
                s2 = 181
                s3 = 2
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = mission.remainingFee
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = globals[149]
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 1773:
                s0 = l0
                s1 = 126
                s1 = string(String(s1))
                s0 = equal(s0, s1) ? 1 : 0
                if s0 == 0 { pc = 1950; continue }
                s0 = globals[149]
                s1 = mission.requiredLoot
                s2 = globals[128]
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 1875; continue }
                s0 = globals[149]
                s1 = mission.requiredLoot
                s2 = globals[128]
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                globals[149] = s0
                s0 = mission.requiredLoot
                s1 = globals[128]
                s2 = 0
                try store(s0, s1, s2)
                s0 = 221
                s1 = globals[128]
                s0 = narrow32(s0 &+ s1)
                s1 = 227
                if s0 != s1 { pc = 1930; continue }
                s0 = 34
                s1 = values([5, 5], "[B")
                s2 = globals[43]
                s3 = globals[145]
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s2 = try element(s2, s3)
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 0
                s4 = values([126], "array")
                s5 = 189
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 1875:
                s0 = 0
                s1 = 0
                s2 = 181
                s3 = 2
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = mission.requiredLoot
                s9 = globals[128]
                s8 = try element(s8, s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = globals[149]
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 136
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 1930:
                s0 = try showInformationPrice()
                return s0
            case 1934:
                s0 = l0
                s1 = 126
                s1 = string(String(s1))
                s0 = equal(s0, s1) ? 1 : 0
                if s0 == 0 { pc = 1950; continue }
                s0 = try showInformationPrice()
                return s0
            case 1950:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func showInformationPrice() throws -> Int {
        var l0 = 0
        var l1 = 0
        var l2 = 0
        var l3 = 0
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
                l0 = s0
                s0 = 1
                l1 = s0
                pc = 4; continue
            case 4:
                s0 = l1
                s1 = mission.requiredLoot
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 29; continue }
                s0 = mission.requiredLoot
                s1 = l1
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 23; continue }
                l0 = narrow32(l0 &+ (1))
                pc = 23; continue
            case 23:
                l1 = narrow32(l1 &+ (1))
                pc = 4; continue
            case 29:
                s0 = l0
                s0 = try array(s0, "array")
                l1 = s0
                s0 = l0
                s1 = 1
                s0 = try matrix(s0, s1, "array")
                l2 = s0
                s0 = 0
                l0 = s0
                s0 = 1
                l3 = s0
                pc = 44; continue
            case 44:
                s0 = l3
                s1 = mission.requiredLoot
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 95; continue }
                s0 = mission.requiredLoot
                s1 = l3
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 89; continue }
                s0 = l2
                s1 = l0
                s0 = try element(s0, s1)
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = mission.requiredLoot
                s5 = l3
                s4 = try element(s4, s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l1
                s1 = l0
                l0 = narrow32(l0 &+ (1))
                s2 = 228
                s3 = l3
                s2 = narrow32(s2 &+ s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                pc = 89; continue
            case 89:
                l3 = narrow32(l3 &+ (1))
                pc = 44; continue
            case 95:
                s0 = l0
                if s0 <= 0 { pc = 116; continue }
                s0 = 20
                s1 = 0
                s2 = l1
                s3 = l2
                s4 = 143
                s4 = try localizedGlyphs(s4)
                s5 = 2
                try configureMenu(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 116:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func showHiredCrewMenu() throws -> Int {
        var l0 = 0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[143]
                s0 = try object(s0).data.isEmpty ? 1 : 0
                if s0 == 0 { pc = 11; continue }
                s0 = 0
                return s0
            case 11:
                s0 = globals[143]
                s0 = try object(s0).data.count
                s0 = try array(s0, "array")
                l0 = s0
                s0 = globals[143]
                s0 = try object(s0).data.count
                s1 = 1
                s0 = try matrix(s0, s1, "array")
                l1 = s0
                s0 = globals[143]
                s0 = try object(s0).data.count
                s1 = 2
                s0 = try matrix(s0, s1, "[B")
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 46; continue
            case 46:
                s0 = l3
                s1 = globals[143]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 128; continue }
                s0 = globals[143]
                s1 = l3
                s0 = try element(s0, s1)
                l4 = s0
                s0 = l0
                s1 = l3
                s2 = 47
                s3 = l4
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = narrow32(s2 &+ s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                s0 = l1
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = l4
                s4 = try object(s4)[crew: .loot] ?? 0
                s5 = 0
                s4 = try element(s4, s5)
                s5 = 1000
                s4 = narrow32(s4 &* s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l2
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 0
                s2 = 42
                try store(s0, s1, narrow8(s2))
                s0 = l2
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 1
                s2 = l4
                s2 = try object(s2)[crew: .id] ?? 0
                try store(s0, s1, narrow8(s2))
                l3 = narrow32(l3 &+ (1))
                pc = 46; continue
            case 128:
                s0 = 29
                s1 = 0
                s2 = 0
                s3 = l0
                s4 = l1
                s5 = l2
                s6 = 0
                s7 = 46
                s8 = 2
                try showChoiceMenu(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                s0 = 1
                return s0
            default: throw Fault.game
            }
        }
    }

    func showToolMenu(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var l5 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var s9 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l2 = s0
                s0 = l0
                s0 = try toolLabelID(s0)
                s1 = 113
                if s0 == s1 { pc = 20; continue }
                s0 = l0
                s0 = try toolLabelID(s0)
                s1 = 114
                if s0 != s1 { pc = 25; continue }
                pc = 20; continue
            case 20:
                s0 = 0
                l2 = s0
                pc = 60; continue
            case 25:
                s0 = 0
                l1 = s0
                pc = 27; continue
            case 27:
                s0 = l1
                s1 = globals[253]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 60; continue }
                s0 = globals[253]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 54; continue }
                s0 = l1
                s1 = 11
                if s0 == s1 { pc = 54; continue }
                l2 = narrow32(l2 &+ (1))
                pc = 54; continue
            case 54:
                l1 = narrow32(l1 &+ (1))
                pc = 27; continue
            case 60:
                s0 = l0
                s0 = try toolLabelID(s0)
                s1 = 113
                if s0 == s1 { pc = 78; continue }
                s0 = l0
                s0 = try toolLabelID(s0)
                s1 = 114
                if s0 != s1 { pc = 144; continue }
                pc = 78; continue
            case 78:
                s0 = 0
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 8
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = l0
                try store(s2, s3, narrow8(s4))
                s2 = l0
                s2 = try toolLabelID(s2)
                s3 = 113
                if s2 != s3 { pc = 105; continue }
                s2 = 83
                pc = 107; continue
            case 105:
                s2 = 84
                pc = 107; continue
            case 107:
                s3 = 1
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = globals[253]
                s9 = 0
                s8 = try element(s8, s9)
                s9 = l0
                s8 = try element(s8, s9)
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = l0
                s5 = try toolLabelID(s5)
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 144:
                s0 = l2
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = try array(s0, "array")
                l3 = s0
                s0 = l2
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = try matrix(s0, s1, "array")
                l4 = s0
                s0 = l2
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = try matrix(s0, s1, "[B")
                l5 = s0
                s0 = l3
                s1 = 0
                s2 = 81
                try store(s0, s1, narrow16(s2))
                s0 = l4
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 0
                s2 = 0
                try store(s0, s1, s2)
                s0 = l4
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 1
                s2 = 0
                try store(s0, s1, s2)
                s0 = l5
                s1 = 0
                s2 = 0
                try store(s0, s1, s2)
                s0 = 1
                l2 = s0
                s0 = 0
                l1 = s0
                pc = 198; continue
            case 198:
                s0 = l1
                s1 = globals[253]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 294; continue }
                s0 = globals[253]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 288; continue }
                s0 = l1
                s1 = 11
                if s0 == s1 { pc = 288; continue }
                s0 = l3
                s1 = l2
                s2 = 82
                try store(s0, s1, narrow16(s2))
                s0 = l4
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 0
                s2 = make("Short")
                s3 = s2
                s4 = 51
                s5 = l1
                s4 = narrow32(s4 &+ s5)
                s4 = narrow16(s4)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l4
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 1
                s2 = make("Integer")
                s3 = s2
                s4 = globals[253]
                s5 = l1
                s4 = try element(s4, s5)
                s5 = l0
                s4 = try element(s4, s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l5
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 0
                s2 = 4
                try store(s0, s1, narrow8(s2))
                s0 = l5
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 1
                s2 = globals[252]
                s3 = l1
                s2 = try element(s2, s3)
                s3 = 4
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                l2 = narrow32(l2 &+ (1))
                pc = 288; continue
            case 288:
                l1 = narrow32(l1 &+ (1))
                pc = 198; continue
            case 294:
                s0 = 0
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 8
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = l0
                try store(s2, s3, narrow8(s4))
                s2 = l3
                s3 = l4
                s4 = l5
                s5 = 0
                s6 = l0
                s6 = try toolLabelID(s6)
                s7 = 1
                try showCompactChoiceMenu(s0, s1, s2, s3, s4, s5, s6, s7)
                return
            default: throw Fault.game
            }
        }
    }
}
