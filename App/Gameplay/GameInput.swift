import Foundation

extension Game {
    func actionForKey(_ keyCode: Int) -> Int {
        if keyCode == globals[278] || keyCode == globals[280] { return 12 }
        if keyCode == globals[279] || keyCode == globals[281] { return 13 }
        return switch keyCode {
        case 42: 0
        case 35: 1
        case 50, -1: 2
        case 56, -2: 3
        case 52, -3: 4
        case 54, -4: 5
        case 49: 6
        case 51: 7
        case 55: 8
        case 57: 9
        case 53, -5: 10
        case 48: 11
        default: Self.noKey
        }
    }

    @discardableResult func currentCrewAction(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var s0 = 0
        var s1 = 0
        s0 = 999999
        globals[127] = s0
        s0 = l0
        s1 = l1
        s0 = actionForKey(s1)
        return s0
    }

    func drawGame(_ canvas: Int) throws {
        let frameGraphics = try graphics(for: screen)
        let state = try object(canvas)
        let requestedLayout = state.fields[307] ?? 0
        if requestedLayout > 0 {
            switch requestedLayout {
            case 1:
                globals[290] = globals[294]
                globals[291] = globals[295]
                globals[303] = globals[305]
                globals[289] = globals[287]
            case 7:
                globals[290] = globals[292]
                globals[291] = globals[293]
                globals[303] = globals[304]
                globals[289] = globals[286]
            default: break
            }
            let lastControl = try object(globals[303]).data.count - 1
            try store(globals[301], lastControl, 1)
            state.fields[307] = 0
        }
        try drawCurrentScene(canvas, frameGraphics)
    }

    func press(_ a0: Int, _ a1: Int, _ a2: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[97]
                s1 = 3
                if s0 != s1 { pc = 509; continue }
                s0 = globals[151]
                s1 = -1
                if s0 != s1 { pc = 509; continue }
                s0 = globals[113]
                if s0 == 0 { pc = 321; continue }
                s0 = 0
                l3 = s0
                s0 = 0
                l4 = s0
                s0 = 0
                l5 = s0
                pc = 28; continue
            case 28:
                s0 = l5
                s1 = globals[146]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 184; continue }
                s0 = globals[117]
                s1 = l3
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s3 = globals[119]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                s0 = globals[118]
                s1 = l4
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = globals[120]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l7 = s0
                s0 = l1
                s1 = l6
                if s0 < s1 { pc = 158; continue }
                s0 = l1
                s1 = l6
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 > s1 { pc = 158; continue }
                s0 = l2
                s1 = l7
                if s0 < s1 { pc = 158; continue }
                s0 = l2
                s1 = l7
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 > s1 { pc = 158; continue }
                s0 = globals[115]
                s1 = l3
                if s0 != s1 { pc = 144; continue }
                s0 = globals[116]
                s1 = l4
                if s0 != s1 { pc = 144; continue }
                s0 = l0
                s1 = 53
                try keyDown(s0, s1)
                pc = 153; continue
            case 144:
                s0 = l3
                globals[115] = s0
                s0 = l4
                globals[116] = s0
                pc = 153; continue
            case 153:
                s0 = 1
                globals[112] = s0
                return
            case 158:
                s0 = l3
                s1 = 5
                if s0 < s1 { pc = 171; continue }
                l4 = narrow32(l4 &+ (1))
                s0 = 0
                l3 = s0
                pc = 174; continue
            case 171:
                l3 = narrow32(l3 &+ (1))
                pc = 174; continue
            case 174:
                s0 = l5
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l5 = s0
                pc = 28; continue
            case 184:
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
                l5 = s0
                s0 = globals[166]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = l5
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                l6 = s0
                s0 = globals[118]
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l4
                s2 = globals[251]
                s3 = 26
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s3 = globals[120]
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l7 = s0
                s0 = l2
                s1 = l7
                if s0 < s1 { pc = 320; continue }
                s0 = l2
                s1 = l7
                s2 = globals[251]
                s3 = 9
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 > s1 { pc = 320; continue }
                s0 = l1
                s1 = l6
                if s0 < s1 { pc = 320; continue }
                s0 = l1
                s1 = l6
                s2 = l5
                s1 = narrow32(s1 &+ s2)
                if s0 > s1 { pc = 320; continue }
                s0 = l1
                s1 = l6
                s2 = l5
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 311; continue }
                s0 = l0
                s1 = globals[284]
                s2 = 4
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                pc = 508; continue
            case 311:
                s0 = l0
                s1 = globals[284]
                s2 = 5
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                pc = 320; continue
            case 320:
                return
            case 321:
                s0 = 0
                l3 = s0
                pc = 323; continue
            case 323:
                s0 = l3
                s1 = globals[285]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 508; continue }
                s0 = l1
                s1 = globals[249]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s2 = globals[285]
                s3 = l3
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 502; continue }
                s0 = l1
                s1 = globals[249]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s2 = globals[285]
                s3 = l3
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 502; continue }
                s0 = l2
                s1 = globals[249]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                s2 = globals[285]
                s3 = l3
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 502; continue }
                s0 = l2
                s1 = globals[249]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                s2 = globals[285]
                s3 = l3
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 502; continue }
                s0 = l3
                s1 = 2
                if s0 <= s1 { pc = 440; continue }
                s0 = l3
                s1 = 7
                if s0 >= s1 { pc = 440; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 6
                s2 = l3
                s1 = narrow32(s1 &+ s2)
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 440; continue }
                pc = 502; continue
            case 440:
                s0 = globals[139]
                s1 = l3
                s1 = narrow8(s1)
                if s0 != s1 { pc = 455; continue }
                s0 = l0
                s1 = 53
                try keyDown(s0, s1)
                return
            case 455:
                s0 = l3
                s1 = 1
                if s0 <= s1 { pc = 476; continue }
                s0 = l3
                s1 = 7
                if s0 >= s1 { pc = 476; continue }
                s0 = globals[142]
                s1 = l3
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                globals[125] = s0
                pc = 476; continue
            case 476:
                s0 = l3
                s0 = narrow8(s0)
                globals[139] = s0
                s0 = globals[249]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                globals[137] = s0
                s0 = globals[249]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 1
                s0 = try element(s0, s1)
                globals[138] = s0
                return
            case 502:
                l3 = narrow32(l3 &+ (1))
                pc = 323; continue
            case 508:
                return
            case 509:
                s0 = globals[97]
                s1 = 2
                if s0 != s1 { pc = 829; continue }
                s0 = globals[216]
                s1 = 1
                if s0 != s1 { pc = 829; continue }
                s0 = globals[195]
                s1 = s0
                l4 = s1
                s1 = globals[198]
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                s0 = l1
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 589; continue }
                s0 = l1
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 589; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 589; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 589; continue }
                s0 = l0
                s1 = globals[284]
                s2 = 4
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                return
            case 589:
                s0 = globals[221]
                s0 = try object(s0).data.count
                s1 = 1
                if s0 <= s1 { pc = 651; continue }
                s0 = l1
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 651; continue }
                s0 = l1
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 651; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 651; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 651; continue }
                s0 = l0
                s1 = globals[284]
                s2 = 5
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                return
            case 651:
                s0 = l1
                s1 = globals[188]
                if s0 <= s1 { pc = 828; continue }
                s0 = l1
                s1 = globals[188]
                s2 = globals[190]
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 828; continue }
                s0 = l2
                s1 = globals[189]
                if s0 <= s1 { pc = 803; continue }
                s0 = l2
                s1 = globals[189]
                s2 = globals[191]
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 803; continue }
                s0 = 0
                l3 = s0
                s0 = l4
                l6 = s0
                pc = 693; continue
            case 693:
                s0 = l2
                s1 = l6
                if s0 < s1 { pc = 715; continue }
                s0 = l2
                s1 = l6
                s2 = globals[203]
                s3 = globals[224]
                s4 = l3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                if s0 <= s1 { pc = 741; continue }
                pc = 715; continue
            case 715:
                s0 = l6
                s1 = globals[203]
                s2 = globals[224]
                s3 = l3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                l3 = narrow32(l3 &+ (1))
                s0 = l3
                s1 = globals[224]
                s1 = try object(s1).data.count
                if s0 != s1 { pc = 693; continue }
                return
            case 741:
                s0 = l3
                s1 = globals[206]
                if s0 != s1 { pc = 757; continue }
                s0 = l0
                s1 = 53
                try keyDown(s0, s1)
                pc = 828; continue
            case 757:
                s0 = globals[206]
                s1 = l3
                s0 = narrow32(s0 &- s1)
                s1 = s0
                l7 = s1
                if s0 <= 0 { pc = 785; continue }
                pc = 768; continue
            case 768:
                s0 = l7
                if s0 <= 0 { pc = 802; continue }
                s0 = l0
                s1 = 50
                try keyDown(s0, s1)
                l7 = narrow32(l7 &+ (-1))
                pc = 768; continue
            case 785:
                s0 = l7
                if s0 >= 0 { pc = 802; continue }
                s0 = l0
                s1 = 56
                try keyDown(s0, s1)
                l7 = narrow32(l7 &+ (1))
                pc = 785; continue
            case 802:
                return
            case 803:
                s0 = l2
                s1 = l4
                if s0 >= s1 { pc = 816; continue }
                s0 = l0
                s1 = 50
                try keyDown(s0, s1)
                return
            case 816:
                s0 = l2
                s1 = l5
                if s0 <= s1 { pc = 828; continue }
                s0 = l0
                s1 = 56
                try keyDown(s0, s1)
                pc = 828; continue
            case 828:
                return
            case 829:
                s0 = globals[97]
                s1 = 2
                if s0 != s1 { pc = 987; continue }
                s0 = globals[216]
                if s0 != 0 { pc = 987; continue }
                s0 = globals[195]
                s1 = globals[198]
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                l3 = s0
                s0 = l1
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 906; continue }
                s0 = l1
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 906; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 906; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 4
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 906; continue }
                s0 = l0
                s1 = globals[284]
                s2 = 4
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                return
            case 906:
                s0 = globals[221]
                s0 = try object(s0).data.count
                s1 = 1
                if s0 <= s1 { pc = 968; continue }
                s0 = l1
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 968; continue }
                s0 = l1
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 968; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 968; continue }
                s0 = l2
                s1 = globals[283]
                s2 = 5
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                if s0 > s1 { pc = 968; continue }
                s0 = l0
                s1 = globals[284]
                s2 = 5
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                return
            case 968:
                s0 = l2
                s1 = l3
                if s0 >= s1 { pc = 980; continue }
                s0 = l0
                s1 = 50
                try keyDown(s0, s1)
                return
            case 980:
                s0 = l0
                s1 = 56
                try keyDown(s0, s1)
                return
            case 987:
                s0 = globals[97]
                s1 = 1
                if s0 != s1 { pc = 1143; continue }
                s0 = globals[300]
                if s0 == 0 { pc = 1134; continue }
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 1012; continue }
                s0 = mission.phaseCode
                if s0 == 0 { pc = 1019; continue }
                pc = 1012; continue
            case 1012:
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 1134; continue }
                pc = 1019; continue
            case 1019:
                s0 = globals[303]
                s0 = try object(s0).data.count
                l3 = s0
                s0 = 0
                l4 = s0
                pc = 1027; continue
            case 1027:
                s0 = l4
                s1 = l3
                if s0 >= s1 { pc = 1134; continue }
                s0 = l1
                s1 = globals[290]
                s2 = l4
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 1128; continue }
                s0 = l1
                s1 = globals[290]
                s2 = l4
                s1 = try element(s1, s2)
                s2 = globals[298]
                s1 = narrow32(s1 &+ s2)
                if s0 > s1 { pc = 1128; continue }
                s0 = l2
                s1 = globals[291]
                s2 = l4
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 1128; continue }
                s0 = l2
                s1 = globals[291]
                s2 = l4
                s1 = try element(s1, s2)
                s2 = globals[299]
                s1 = narrow32(s1 &+ s2)
                if s0 > s1 { pc = 1128; continue }
                s0 = globals[303]
                s1 = l4
                s0 = try element(s0, s1)
                s1 = 55
                if s0 != s1 { pc = 1110; continue }
                s0 = l3
                s1 = 1
                if s0 != s1 { pc = 1104; continue }
                s0 = l0
                s1 = 7
                try object(s0).fields[307] = s1
                return
            case 1104:
                s0 = l0
                s1 = 1
                try object(s0).fields[307] = s1
                return
            case 1110:
                s0 = globals[301]
                s1 = l4
                s2 = 1
                try store(s0, s1, narrow8(s2))
                s0 = l0
                s1 = globals[303]
                s2 = l4
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                return
            case 1128:
                l4 = narrow32(l4 &+ (1))
                pc = 1027; continue
            case 1134:
                s0 = l1
                s1 = l2
                s0 = try handleMissionTouch(s0, s1)
                if s0 == 0 { pc = 1143; continue }
                return
            case 1143:
                s0 = 0
                l3 = s0
                pc = 1145; continue
            case 1145:
                s0 = l3
                s1 = 14
                if s0 >= s1 { pc = 1211; continue }
                s0 = l1
                s1 = globals[283]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                if s0 <= s1 { pc = 1205; continue }
                s0 = l1
                s1 = globals[283]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 >= s1 { pc = 1205; continue }
                s0 = l2
                s1 = globals[283]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                if s0 <= s1 { pc = 1205; continue }
                s0 = l2
                s1 = globals[283]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                if s0 >= s1 { pc = 1205; continue }
                s0 = l0
                s1 = globals[284]
                s2 = l3
                s1 = try element(s1, s2)
                try keyDown(s0, s1)
                return
            case 1205:
                l3 = narrow32(l3 &+ (1))
                pc = 1145; continue
            case 1211:
                return
            default: throw Fault.game
            }
        }
    }

    func releaseTouch(_ canvas: Int, _ x: Int, _ y: Int) throws {
        try keyUp(canvas, 0)
    }

    func setTouchRegion(_ index: Int, _ x: Int, _ y: Int, _ width: Int, _ height: Int) throws {
        if index == 4 || index == 5 {
            try store(globals[284], 4, globals[278])
            try store(globals[284], 5, globals[279])
        }
        let region = try element(globals[283], index)
        try store(region, 0, x)
        try store(region, 1, narrow32(x &+ width))
        try store(region, 2, y)
        try store(region, 3, narrow32(y &+ height))
    }

    func layoutMenuTouchRegions(_ x: Int, _ y: Int, _ width: Int, _ height: Int) throws {
        let right = narrow32(x &+ width)
        let bottom = narrow32(y &+ height)
        let screenWidth = globals[16]
        let screenHeight = globals[17]
        try setTouchRegion(2, 0, 0, 0, 0)
        try setTouchRegion(3, x, y, width, height)
        try setTouchRegion(6, x, 0, width, y)
        try setTouchRegion(7, x, bottom, width, screenHeight)
        try setTouchRegion(8, 0, y, x, height)
        try setTouchRegion(9, right, y, screenWidth, height)
        try setTouchRegion(10, 0, 0, x, y)
        try setTouchRegion(11, right, 0, screenWidth, y)
        try setTouchRegion(12, 0, bottom, x, screenHeight)
        try setTouchRegion(13, right, bottom, screenWidth, screenHeight)
    }

    @discardableResult func usesExpandedTouchRegions() throws -> Int {
        globals[300]
    }

    @discardableResult func supportsTouchInput(_ canvas: Int) throws -> Int {
        1
    }

    func initializeCanvasLayout() throws {
        globals[278] = 21
        globals[279] = 22
        globals[280] = -20
        globals[281] = -21
        globals[282] = 0
        globals[283] = try matrix(14, 4, "array")
        globals[284] = values([
            42, 35, 48, 53, globals[278], globals[279], 50, 56, 52, 54, 49, 51, 55, 57,
        ])
        // Office touch targets use the original pixel dimensions at 2× scale.
        let controlSizes = [[46, 36], [56, 22], [70, 120], [34, 52], [24, 76],
                            [32, 80], [23, 58], [92, 22], [24, 24]]
        globals[285] = values(controlSizes.map { values($0) })
        globals[304] = values([48, 53, 49, 51, 57, 35, 42, 55])
        globals[305] = values([55])
        globals[306] = values([48, 53, 50, 52, 54, 56])
    }
}
