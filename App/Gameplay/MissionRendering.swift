import Foundation

extension Game {
    func drawMapObject(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var l10 = 0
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
        var s8 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 377; continue }
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 6
                if s0 != s1 { pc = 39; continue }
                s0 = mission.remainingFee
                if s0 > 0 { pc = 38; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 32
                if s0 != s1 { pc = 39; continue }
                pc = 38; continue
            case 38:
                return
            case 39:
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 4
                if s0 != s1 { pc = 65; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 32
                if s0 != s1 { pc = 65; continue }
                return
            case 65:
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 22
                if s0 == s1 { pc = 92; continue }
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 23
                if s0 == s1 { pc = 92; continue }
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 24
                if s0 != s1 { pc = 124; continue }
                pc = 92; continue
            case 92:
                s0 = l1
                s1 = 47
                s2 = 0
                s3 = globals[22]
                s4 = l0
                s4 = try object(s4)[map: .column] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l0
                s5 = try object(s5)[map: .row] ?? 0
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 284; continue
            case 124:
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 6
                if s0 != s1 { pc = 165; continue }
                s0 = l0
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 != 0 { pc = 145; continue }
                s0 = 16711680
                pc = 161; continue
            case 145:
                s0 = l0
                s0 = try object(s0)[map: .contents] ?? 0
                s1 = 1
                if s0 != s1 { pc = 158; continue }
                s0 = 315140
                pc = 161; continue
            case 158:
                s0 = 255
                pc = 161; continue
            case 161:
                l2 = s0
                pc = 243; continue
            case 165:
                s0 = l0
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 <= 0 { pc = 177; continue }
                s0 = 12058726
                pc = 178; continue
            case 177:
                s0 = 0
                pc = 178; continue
            case 178:
                l2 = s0
                s0 = globals[252]
                s1 = l0
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 202; continue }
                s0 = 5855577
                l2 = s0
                pc = 232; continue
            case 202:
                s0 = mission.requiredLoot
                s1 = l0
                s1 = try object(s1)[map: .value] ?? 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 230; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 20
                if s0 != s1 { pc = 232; continue }
                pc = 230; continue
            case 230:
                s0 = 0
                l2 = s0
                pc = 232; continue
            case 232:
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 11
                if s0 != s1 { pc = 243; continue }
                s0 = 0
                l2 = s0
                pc = 243; continue
            case 243:
                s0 = l1
                s1 = globals[252]
                s2 = l0
                s2 = try object(s2)[map: .kind] ?? 0
                s1 = try element(s1, s2)
                s2 = 4
                s1 = try element(s1, s2)
                s2 = l0
                s2 = try object(s2)[map: .orientation] ?? 0
                s3 = globals[22]
                s4 = l0
                s4 = try object(s4)[map: .column] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l0
                s5 = try object(s5)[map: .row] ?? 0
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                s5 = l2
                try drawMapObjectMarker(s0, s1, s2, s3, s4, s5)
                pc = 284; continue
            case 284:
                s0 = l0
                s0 = try object(s0)[map: .workProgress] ?? 0
                if s0 <= 0 { pc = 330; continue }
                s0 = l0
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = mission.routes.clock
                if s0 > s1 { pc = 330; continue }
                s0 = l1
                s1 = 2
                s2 = 18
                s3 = globals[22]
                s4 = l0
                s4 = try object(s4)[map: .column] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l0
                s5 = try object(s5)[map: .row] ?? 0
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 330; continue
            case 330:
                s0 = l0
                s0 = try object(s0)[map: .workState] ?? 0
                if s0 <= 0 { pc = 945; continue }
                s0 = l0
                s0 = try object(s0)[map: .workState] ?? 0
                s1 = mission.routes.clock
                if s0 > s1 { pc = 945; continue }
                s0 = l1
                s1 = 2
                s2 = 19
                s3 = globals[22]
                s4 = l0
                s4 = try object(s4)[map: .column] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l0
                s5 = try object(s5)[map: .row] ?? 0
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                return
            case 377:
                s0 = l0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = s0
                l3 = s1
                s1 = 6
                if s0 != s1 { pc = 407; continue }
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 32
                if s0 != s1 { pc = 407; continue }
                s0 = 4
                l3 = s0
                pc = 407; continue
            case 407:
                s0 = globals[252]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 6
                s0 = try bitIsSet(s0, s1)
                if s0 != 0 { pc = 437; continue }
                s0 = globals[252]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 7
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 441; continue }
                pc = 437; continue
            case 437:
                s0 = 1
                pc = 442; continue
            case 441:
                s0 = 0
                pc = 442; continue
            case 442:
                l4 = s0
                s0 = l3
                s1 = 6
                if s0 != s1 { pc = 457; continue }
                s0 = mission.remainingFee
                if s0 <= 0 { pc = 457; continue }
                return
            case 457:
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 472; continue }
                s0 = l3
                s1 = 4
                if s0 != s1 { pc = 472; continue }
                return
            case 472:
                s0 = l3
                s1 = 9
                if s0 != s1 { pc = 506; continue }
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 488; continue }
                return
            case 488:
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 501; continue }
                s0 = 1
                pc = 502; continue
            case 501:
                s0 = 0
                pc = 502; continue
            case 502:
                l2 = s0
                pc = 521; continue
            case 506:
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 519; continue }
                s0 = 1
                pc = 520; continue
            case 519:
                s0 = 0
                pc = 520; continue
            case 520:
                l2 = s0
                pc = 521; continue
            case 521:
                s0 = l4
                if s0 == 0 { pc = 790; continue }
                s0 = 0
                l5 = s0
                s0 = 0
                l6 = s0
                s0 = 0
                l7 = s0
                s0 = 0
                l8 = s0
                s0 = 0
                l9 = s0
                s0 = 0
                l10 = s0
                s0 = globals[252]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 6
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 625; continue }
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                s1 = 2
                if s0 != s1 { pc = 572; continue }
                s0 = 24
                pc = 573; continue
            case 572:
                s0 = 0
                pc = 573; continue
            case 573:
                l7 = s0
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                if s0 != 0 { pc = 587; continue }
                s0 = 24
                pc = 588; continue
            case 587:
                s0 = 0
                pc = 588; continue
            case 588:
                l8 = s0
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                s1 = 3
                if s0 != s1 { pc = 603; continue }
                s0 = 24
                pc = 604; continue
            case 603:
                s0 = 0
                pc = 604; continue
            case 604:
                l9 = s0
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                s1 = 1
                if s0 != s1 { pc = 619; continue }
                s0 = 24
                pc = 620; continue
            case 619:
                s0 = 0
                pc = 620; continue
            case 620:
                l10 = s0
                pc = 733; continue
            case 625:
                s0 = globals[252]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 7
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 733; continue }
                s0 = globals[33]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[map: .orientation] ?? 0
                s0 = try element(s0, s1)
                s1 = 24
                s0 = narrow32(s0 &* s1)
                l5 = s0
                s0 = globals[33]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[map: .orientation] ?? 0
                s0 = try element(s0, s1)
                s1 = 24
                s0 = narrow32(s0 &* s1)
                l6 = s0
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                if s0 != 0 { pc = 682; continue }
                s0 = 24
                pc = 683; continue
            case 682:
                s0 = 0
                pc = 683; continue
            case 683:
                l7 = s0
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                s1 = 2
                if s0 != s1 { pc = 698; continue }
                s0 = 24
                pc = 699; continue
            case 698:
                s0 = 0
                pc = 699; continue
            case 699:
                l8 = s0
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                s1 = 1
                if s0 != s1 { pc = 714; continue }
                s0 = 24
                pc = 715; continue
            case 714:
                s0 = 0
                pc = 715; continue
            case 715:
                l9 = s0
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                s1 = 3
                if s0 != s1 { pc = 730; continue }
                s0 = 24
                pc = 731; continue
            case 730:
                s0 = 0
                pc = 731; continue
            case 731:
                l10 = s0
                pc = 733; continue
            case 733:
                s0 = l1
                s1 = 4
                s2 = globals[252]
                s3 = l3
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[map: .orientation] ?? 0
                s2 = try element(s2, s3)
                s3 = l2
                s2 = narrow32(s2 &+ s3)
                s2 = narrow8(s2)
                s3 = globals[22]
                s4 = l0
                s4 = try object(s4)[map: .column] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = l5
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l0
                s5 = try object(s5)[map: .row] ?? 0
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                s5 = l6
                s4 = narrow32(s4 &+ s5)
                s5 = l7
                s6 = l8
                s7 = l9
                s8 = l10
                try drawSpriteRegion(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                pc = 830; continue
            case 790:
                s0 = l1
                s1 = 4
                s2 = globals[252]
                s3 = l3
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[map: .orientation] ?? 0
                s2 = try element(s2, s3)
                s3 = l2
                s2 = narrow32(s2 &+ s3)
                s2 = narrow8(s2)
                s3 = globals[22]
                s4 = l0
                s4 = try object(s4)[map: .column] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l0
                s5 = try object(s5)[map: .row] ?? 0
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 830; continue
            case 830:
                s0 = l3
                s1 = 9
                if s0 != s1 { pc = 945; continue }
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 889; continue }
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 889; continue }
                s0 = l1
                s1 = l0
                s1 = try object(s1)[map: .liveProgress] ?? 0
                s2 = 1
                s1 = try element(s1, s2)
                s1 = string(String(s1))
                s2 = globals[22]
                s3 = l0
                s3 = try object(s3)[map: .column] ?? 0
                s4 = 48
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                s3 = globals[23]
                s4 = l0
                s4 = try object(s4)[map: .row] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                try drawString(s0, s1, s2, s3)
                pc = 889; continue
            case 889:
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 945; continue }
                s0 = l1
                s1 = 11
                s2 = globals[37]
                s3 = l0
                s3 = try object(s3)[map: .contents] ?? 0
                s2 = try element(s2, s3)
                s3 = globals[22]
                s4 = l0
                s4 = try object(s4)[map: .column] ?? 0
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l0
                s5 = try object(s5)[map: .row] ?? 0
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = globals[35]
                s1 = l0
                s1 = try object(s1)[map: .contents] ?? 0
                s0 = try element(s0, s1)
                globals[36] = s0
                pc = 945; continue
            case 945:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMapObjectProgress(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        var l4 = 0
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
                s0 = l2
                if s0 <= 0 { pc = 91; continue }
                s0 = 360
                s1 = l3
                if s1 == 0 { pc = 20; continue }
                s1 = l0
                s1 = try object(s1)[map: .liveProgress] ?? 0
                s2 = 0
                s1 = try element(s1, s2)
                pc = 26; continue
            case 20:
                s1 = l0
                s1 = try object(s1)[map: .liveProgress] ?? 0
                s2 = 1
                s1 = try element(s1, s2)
                pc = 26; continue
            case 26:
                s0 = narrow32(s0 &* s1)
                s1 = l2
                s0 = narrow32(s0 / (try divisor(s1)))
                l4 = s0
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = 16
                s4 = 16
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l1
                s1 = l3
                if s1 == 0 { pc = 51; continue }
                s1 = 10027008
                pc = 54; continue
            case 51:
                s1 = 26112
                pc = 54; continue
            case 54:
                try setColor(s0, rgb: s1)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = 15
                s4 = 15
                s5 = 0
                s6 = 360
                try fillArc(s0, x: s1, y: s2, width: s3, height: s4, startAngle: s5, sweep: s6)
                s0 = l1
                s1 = 16777215
                try setColor(s0, rgb: s1)
                s0 = l1
                s1 = 0
                s2 = 0
                s3 = 15
                s4 = 15
                s5 = 90
                s6 = l4
                try fillArc(s0, x: s1, y: s2, width: s3, height: s4, startAngle: s5, sweep: s6)
                pc = 91; continue
            case 91:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMissionScreen(_ a0: Int) throws {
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
                s0 = globals[28]
                if s0 != 0 { pc = 7; continue }
                return
            case 7:
                s0 = 1
                globals[100] = s0
                s0 = globals[29]
                if s0 == 0 { pc = 88; continue }
                s0 = mission.map.width
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = globals[16]
                if s0 < s1 { pc = 41; continue }
                s0 = mission.map.height
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = globals[18]
                if s0 >= s1 { pc = 88; continue }
                pc = 41; continue
            case 41:
                s0 = globals[28]
                s1 = mission.phaseCode
                if s1 != 0 { pc = 54; continue }
                s1 = 0
                pc = 57; continue
            case 54:
                s1 = 10066329
                pc = 57; continue
            case 57:
                try setColor(s0, rgb: s1)
                s0 = globals[28]
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = globals[28]
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 88; continue
            case 88:
                s0 = l0
                try drawMissionMap(s0)
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 107; continue }
                s0 = l0
                try drawMissionObjects(s0)
                s0 = l0
                try drawCrewStatusIcons(s0)
                pc = 107; continue
            case 107:
                s0 = l0
                try drawMissionCrew(s0)
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 122; continue }
                s0 = l0
                try drawMapControls(s0)
                pc = 122; continue
            case 122:
                s0 = l0
                try drawMissionStatusBar(s0)
                s0 = l0
                try drawMissionTimer(s0)
                s0 = l0
                s1 = globals[135]
                s2 = globals[136]
                s3 = 0
                try drawContextIcon(s0, s1, s2, s3)
                s0 = 0
                globals[29] = s0
                s0 = 0
                globals[31] = s0
                s0 = globals[30]
                if s0 == 0 { pc = 163; continue }
                s0 = 1
                globals[29] = s0
                s0 = 0
                globals[30] = s0
                pc = 163; continue
            case 163:
                s0 = 0
                globals[100] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func drawMissionStatusBar(_ a0: Int) throws {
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
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = 0
                s2 = globals[17]
                s3 = globals[251]
                s4 = 9
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[16]
                s4 = globals[251]
                s5 = 9
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s1 = globals[27]
                s2 = 0
                s3 = 0
                s4 = 0
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 157; continue }
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 157; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 157; continue }
                s0 = mission.crew.selectedMember
                s0 = try hasActiveCrewAction(s0)
                if s0 == 0 { pc = 157; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 5
                if s0 != s1 { pc = 83; continue }
                s0 = 1
                pc = 92; continue
            case 83:
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .kind] ?? 0
                pc = 92; continue
            case 92:
                l1 = s0
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 3
                if s0 != s1 { pc = 108; continue }
                s0 = 8
                pc = 130; continue
            case 108:
                s0 = globals[253]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .equipment] ?? 0
                s2 = mission.crew.selectedMember
                s2 = try object(s2).fields[269] ?? 0
                s1 = try element(s1, s2)
                s1 = try toolIndex(s1)
                s0 = try element(s0, s1)
                pc = 130; continue
            case 130:
                l2 = s0
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = l0
                s2 = l2
                s3 = mission.crew.selectedMember
                s3 = try object(s3)[crew: .action] ?? 0
                s4 = 3
                if s3 == s4 { pc = 153; continue }
                s3 = 1
                pc = 154; continue
            case 153:
                s3 = 0
                pc = 154; continue
            case 154:
                try drawMapObjectProgress(s0, s1, s2, s3)
                pc = 157; continue
            case 157:
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 444; continue }
                s0 = globals[16]
                s1 = 130
                if s0 >= s1 { pc = 176; continue }
                s0 = 2
                pc = 177; continue
            case 176:
                s0 = 4
                pc = 177; continue
            case 177:
                l1 = s0
                s0 = l0
                s1 = 24
                s2 = 0
                s3 = l1
                s4 = globals[17]
                s5 = globals[251]
                s6 = 24
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 5
                s2 = mission.crew.selectedMember
                s2 = try object(s2)[crew: .id] ?? 0
                s3 = l1
                s4 = globals[251]
                s5 = 24
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = globals[251]
                s5 = 5
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = globals[17]
                s5 = globals[251]
                s6 = 24
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &- s5)
                s5 = globals[251]
                s6 = 24
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &+ s5)
                s5 = globals[251]
                s6 = 5
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &- s5)
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = mission.phaseCode
                if s0 != 0 { pc = 444; continue }
                s0 = globals[89]
                s1 = 6
                if s0 <= s1 { pc = 444; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .carriedWeight] ?? 0
                s1 = mission.crew.selectedMember
                s1 = try object(s1).fields[263] ?? 0
                if s0 >= s1 { pc = 444; continue }
                s0 = globals[17]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                l2 = s0
                s0 = globals[251]
                s1 = 9
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l3 = s0
                s0 = l1
                s1 = globals[251]
                s2 = 24
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l1
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l4 = s1
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                s0 = l2
                s1 = l3
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                s0 = globals[251]
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                l7 = s0
                s0 = globals[251]
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                l8 = s0
                s0 = l0
                s1 = 25
                s2 = 0
                s3 = l4
                s4 = l2
                s5 = l3
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 0
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s1 = l5
                s2 = l6
                s3 = l7
                s4 = l8
                s5 = l8
                s6 = mission.crew.selectedMember
                s6 = try object(s6).fields[263] ?? 0
                s5 = narrow32(s5 &* s6)
                s6 = globals[44]
                s7 = mission.crew.selectedMember
                s7 = try object(s7)[crew: .id] ?? 0
                s6 = try element(s6, s7)
                s7 = 0
                s6 = try element(s6, s7)
                s5 = narrow32(s5 / (try divisor(s6)))
                s4 = narrow32(s4 &- s5)
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 444; continue
            case 444:
                return
            default: throw Fault.game
            }
        }
    }

    func drawCrewSelection(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        var l1 = a1
        var l10 = 0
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
                s0 = globals[17]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                l2 = s0
                s0 = globals[251]
                s1 = 9
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l3 = s0
                s0 = 0
                l4 = s0
                s0 = globals[16]
                s1 = 130
                if s0 >= s1 { pc = 51; continue }
                s0 = 2
                pc = 52; continue
            case 51:
                s0 = 4
                pc = 52; continue
            case 52:
                l5 = s0
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 62; continue }
                s0 = 1
                l1 = s0
                pc = 62; continue
            case 62:
                s0 = l4
                s1 = globals[16]
                if s0 >= s1 { pc = 114; continue }
                s0 = l0
                s1 = l1
                if s1 == 0 { pc = 80; continue }
                s1 = 9
                pc = 82; continue
            case 80:
                s1 = 12
                pc = 82; continue
            case 82:
                s2 = 0
                s3 = l4
                s4 = l2
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l4
                s1 = globals[251]
                s2 = l1
                if s2 == 0 { pc = 103; continue }
                s2 = 9
                pc = 105; continue
            case 103:
                s2 = 12
                pc = 105; continue
            case 105:
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                pc = 62; continue
            case 114:
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 471; continue }
                s0 = l5
                l4 = s0
                s0 = l0
                s1 = 24
                s2 = 0
                s3 = l4
                s4 = globals[17]
                s5 = globals[251]
                s6 = 24
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = 2
                s1 = l4
                s2 = globals[17]
                s3 = globals[251]
                s4 = 24
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[251]
                s4 = 24
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = globals[251]
                s5 = 24
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                try setTouchRegion(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 5
                s2 = mission.crew.selectedMember
                s2 = try object(s2)[crew: .id] ?? 0
                s3 = l4
                s4 = globals[251]
                s5 = 24
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = globals[251]
                s5 = 5
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = globals[17]
                s5 = globals[251]
                s6 = 24
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &- s5)
                s5 = globals[251]
                s6 = 24
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &+ s5)
                s5 = globals[251]
                s6 = 5
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &- s5)
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l4
                s1 = globals[251]
                s2 = 24
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = l5
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l4 = s1
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                s0 = l2
                s1 = l3
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                l7 = s0
                s0 = globals[251]
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                l8 = s0
                s0 = globals[251]
                s1 = 25
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                l9 = s0
                s0 = l0
                s1 = 25
                s2 = 0
                s3 = l4
                s4 = l2
                s5 = l3
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l4
                s1 = globals[251]
                s2 = 25
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = l5
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = 0
                l10 = s0
                pc = 331; continue
            case 331:
                s0 = l10
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .equipment] ?? 0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 418; continue }
                s0 = l0
                s1 = 26
                s2 = 0
                s3 = l4
                s4 = l2
                s5 = l3
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l10
                s0 = try element(s0, s1)
                s1 = 116
                if s0 == s1 { pc = 396; continue }
                s0 = l0
                s1 = 8
                s2 = mission.crew.selectedMember
                s2 = try object(s2)[crew: .equipment] ?? 0
                s3 = l10
                s2 = try element(s2, s3)
                s2 = try toolIndex(s2)
                s3 = l4
                s4 = 2
                s3 = narrow32(s3 &+ s4)
                s4 = l2
                s5 = l3
                s4 = narrow32(s4 &+ s5)
                s5 = 2
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 396; continue
            case 396:
                s0 = l4
                s1 = globals[251]
                s2 = 26
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = l5
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                l10 = narrow32(l10 &+ (1))
                pc = 331; continue
            case 418:
                s0 = l0
                s1 = 0
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s1 = l6
                s2 = l7
                s3 = l8
                s4 = l9
                s5 = l9
                s6 = mission.crew.selectedMember
                s6 = try object(s6)[crew: .carriedWeight] ?? 0
                s5 = narrow32(s5 &* s6)
                s6 = globals[44]
                s7 = mission.crew.selectedMember
                s7 = try object(s7)[crew: .id] ?? 0
                s6 = try element(s6, s7)
                s7 = 0
                s6 = try element(s6, s7)
                s5 = narrow32(s5 / (try divisor(s6)))
                s4 = narrow32(s4 &- s5)
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                return
            case 471:
                s0 = l0
                s1 = 2
                s2 = l2
                s3 = globals[186]
                s2 = narrow32(s2 &+ s3)
                s3 = 1
                s4 = 4
                try drawActionIcon(s0, s1, s2, s3, s4)
                s0 = 2
                s1 = globals[251]
                s2 = 38
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 5
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = l0
                s1 = 262
                s1 = try localizedGlyphs(s1)
                s2 = l4
                s3 = l2
                s4 = globals[251]
                s5 = 9
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = globals[235]
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                try drawGlyphs(s0, s1, s2, s3)
                return
            default: throw Fault.game
            }
        }
    }

    func drawMissionTimer(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 7; continue }
                return
            case 7:
                s0 = mission.routes.clock
                s1 = 60
                s0 = narrow32(s0 / (try divisor(s1)))
                l1 = s0
                s0 = mission.routes.clock
                s1 = l1
                s2 = 60
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                l2 = s0
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 40; continue }
                s0 = mission.remainingTime
                s1 = 30
                s0 = narrow32(s0 &- s1)
                l3 = s0
                pc = 54; continue
            case 40:
                s0 = globals[43]
                s1 = globals[145]
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 0
                s0 = narrow32(s0 &+ s1)
                l3 = s0
                pc = 54; continue
            case 54:
                s0 = make("StringBuffer")
                s1 = s0
                s1 = l1
                s1 = string(String(s1))
                s0 = try appendText(s0, from: s1)
                s1 = 58
                s0 = try appendText(s0, character: s1)
                s1 = l2
                s2 = 10
                if s1 >= s2 { pc = 85; continue }
                s1 = string("0")
                pc = 88; continue
            case 85:
                s1 = string("")
                pc = 88; continue
            case 88:
                s0 = try appendText(s0, from: s1)
                s1 = l2
                s1 = string(String(s1))
                s0 = try appendText(s0, from: s1)
                s0 = try string(object(s0).text)
                l5 = s0
                s0 = globals[241]
                if s0 == 0 { pc = 281; continue }
                s0 = 5
                s1 = globals[234]
                s0 = narrow32(s0 &* s1)
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                s0 = globals[235]
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                l7 = s0
                s0 = l0
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s1 = 11446175
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = globals[16]
                s2 = l6
                s1 = narrow32(s1 &- s2)
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s2 = globals[17]
                s3 = globals[251]
                s4 = 9
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = l7
                s2 = narrow32(s2 &- s3)
                s3 = 4
                s2 = narrow32(s2 &+ s3)
                s3 = l6
                s4 = l7
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = mission.routes.clock
                s1 = l3
                if s0 <= s1 { pc = 232; continue }
                s0 = globals[89]
                s1 = 6
                if s0 <= s1 { pc = 232; continue }
                s0 = l0
                s1 = 16711680
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = globals[16]
                s2 = l6
                s1 = narrow32(s1 &- s2)
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s2 = globals[17]
                s3 = globals[251]
                s4 = 9
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = l7
                s2 = narrow32(s2 &- s3)
                s3 = 4
                s2 = narrow32(s2 &+ s3)
                s3 = l6
                s4 = l7
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 232; continue
            case 232:
                s0 = l0
                s1 = l5
                s2 = globals[16]
                s3 = l6
                s2 = narrow32(s2 &- s3)
                s3 = 2
                s2 = narrow32(s2 &- s3)
                s3 = l6
                s4 = l5
                s4 = try object(s4).text.utf16.count
                s5 = globals[234]
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &- s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s2 = narrow32(s2 &+ s3)
                s3 = globals[17]
                s4 = globals[251]
                s5 = 9
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &- s4)
                s4 = l7
                s3 = narrow32(s3 &- s4)
                s4 = 2
                s3 = narrow32(s3 &+ s4)
                s4 = 4
                s3 = narrow32(s3 &+ s4)
                try drawString(s0, s1, s2, s3)
                return
            case 281:
                s0 = l0
                s1 = 27
                s2 = 0
                s3 = globals[16]
                s4 = globals[251]
                s5 = 27
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &- s4)
                s4 = 2
                s3 = narrow32(s3 &- s4)
                s4 = globals[17]
                s5 = globals[251]
                s6 = 9
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &- s5)
                s5 = 10
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = mission.routes.clock
                s1 = l3
                if s0 <= s1 { pc = 397; continue }
                s0 = globals[89]
                s1 = 6
                if s0 <= s1 { pc = 397; continue }
                s0 = l0
                s1 = 16711680
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = globals[16]
                s2 = globals[251]
                s3 = 27
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s2 = 4
                s1 = narrow32(s1 &+ s2)
                s2 = globals[17]
                s3 = globals[251]
                s4 = 9
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = 10
                s2 = narrow32(s2 &- s3)
                s3 = 4
                s2 = narrow32(s2 &+ s3)
                s3 = globals[251]
                s4 = 27
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = 8
                s3 = narrow32(s3 &- s4)
                s4 = globals[251]
                s5 = 27
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                s5 = 4
                s4 = narrow32(s4 &- s5)
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 397; continue
            case 397:
                s0 = l0
                s1 = l5
                s2 = globals[16]
                s3 = globals[251]
                s4 = 27
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = 2
                s2 = narrow32(s2 &- s3)
                s3 = globals[251]
                s4 = 27
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = 4
                s5 = globals[234]
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &- s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s2 = narrow32(s2 &+ s3)
                s3 = globals[17]
                s4 = globals[251]
                s5 = 9
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &- s4)
                s4 = 10
                s3 = narrow32(s3 &- s4)
                s4 = 9
                s3 = narrow32(s3 &+ s4)
                try drawString(s0, s1, s2, s3)
                return
            default: throw Fault.game
            }
        }
    }

    func drawCrewStatusIcons(_ a0: Int) throws {
        let l0 = a0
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
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 87; continue }
                s0 = l0
                s1 = globals[74]
                if s1 == 0 { pc = 19; continue }
                s1 = 20
                pc = 21; continue
            case 19:
                s1 = 21
                pc = 21; continue
            case 21:
                s2 = 0
                s3 = globals[72]
                s4 = 34
                s3 = narrow32(s3 &+ s4)
                s4 = globals[73]
                s5 = 38
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = globals[75]
                if s1 == 0 { pc = 49; continue }
                s1 = 22
                pc = 51; continue
            case 49:
                s1 = 23
                pc = 51; continue
            case 51:
                s2 = 0
                s3 = globals[72]
                s4 = 34
                s3 = narrow32(s3 &+ s4)
                s4 = globals[73]
                s5 = 10
                s4 = narrow32(s4 &+ s5)
                s5 = globals[251]
                s6 = globals[75]
                if s6 == 0 { pc = 78; continue }
                s6 = 22
                pc = 80; continue
            case 78:
                s6 = 23
                pc = 80; continue
            case 80:
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 87; continue
            case 87:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMapControls(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s10 = 0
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
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 53; continue }
                s0 = l0
                s1 = 10
                s2 = 0
                s3 = globals[72]
                s4 = globals[73]
                s5 = 0
                s6 = 0
                s7 = 0
                s8 = globals[73]
                s9 = globals[251]
                s10 = 46
                s9 = try element(s9, s10)
                s10 = 3
                s9 = try element(s9, s10)
                s8 = narrow32(s8 &+ s9)
                s9 = globals[18]
                s8 = narrow32(s8 &- s9)
                try drawSpriteRegion(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                s0 = l0
                s1 = 14
                s2 = 0
                s3 = globals[76]
                s4 = globals[77]
                try drawSprite(s0, s1, s2, s3, s4)
                return
            case 53:
                s0 = globals[29]
                if s0 == 0 { pc = 68; continue }
                s0 = globals[73]
                s1 = globals[18]
                if s0 <= s1 { pc = 69; continue }
                pc = 68; continue
            case 68:
                return
            case 69:
                s0 = globals[28]
                s1 = 46
                s2 = 0
                s3 = globals[72]
                s4 = globals[73]
                s5 = 0
                s6 = 0
                s7 = 0
                s8 = globals[73]
                s9 = globals[251]
                s10 = 46
                s9 = try element(s9, s10)
                s10 = 3
                s9 = try element(s9, s10)
                s8 = narrow32(s8 &+ s9)
                s9 = globals[18]
                s8 = narrow32(s8 &- s9)
                try drawSpriteRegion(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                s0 = globals[28]
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                return
            default: throw Fault.game
            }
        }
    }

    func layoutMapControls() throws {
        var l0 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[80]
                if s0 == 0 { pc = 13; continue }
                s0 = globals[80]
                s1 = 2
                if s0 != s1 { pc = 42; continue }
                pc = 13; continue
            case 13:
                s0 = globals[22]
                s1 = mission.map.getawayColumn
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                s0 = narrow32(s0 &- s1)
                globals[72] = s0
                s0 = globals[23]
                s1 = mission.map.getawayRow
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                globals[73] = s0
                pc = 42; continue
            case 42:
                s0 = globals[80]
                s1 = 4
                if s0 == s1 { pc = 67; continue }
                s0 = globals[251]
                s1 = 14
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s0 = narrow32(0 &- s0)
                globals[76] = s0
                s0 = globals[73]
                globals[77] = s0
                pc = 67; continue
            case 67:
                s0 = globals[80]
                switch s0 {
                case 0: pc = 108
                case 1: pc = 109
                case 2: pc = 152
                case 3: pc = 157
                case 4: pc = 228
                case 5: pc = 318
                default: pc = 359
                }
                continue
            case 108:
                return
            case 109:
                s0 = globals[72]
                s1 = globals[78]
                s2 = s1
                s3 = 1
                s2 = narrow32(s2 &+ s3)
                globals[78] = s2
                s0 = narrow32(s0 &- s1)
                globals[72] = s0
                s0 = globals[72]
                s1 = 96
                s0 = narrow32(s0 &+ s1)
                if s0 >= 0 { pc = 359; continue }
                s0 = globals[79]
                s1 = s0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                globals[79] = s1
                s1 = 48
                if s0 <= s1 { pc = 359; continue }
                try prepareCrewForMap()
                return
            case 152:
                s0 = 1
                globals[78] = s0
                return
            case 157:
                s0 = globals[72]
                s1 = globals[78]
                s2 = s1
                s3 = 1
                s2 = narrow32(s2 &+ s3)
                globals[78] = s2
                s0 = narrow32(s0 &- s1)
                globals[72] = s0
                s0 = globals[72]
                s1 = 96
                s0 = narrow32(s0 &+ s1)
                if s0 >= 0 { pc = 359; continue }
                s0 = globals[79]
                s1 = s0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                globals[79] = s1
                s1 = 48
                if s0 <= s1 { pc = 359; continue }
                s0 = mission.routes.clock
                s1 = mission.remainingTime
                s2 = 30
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 224; continue }
                try centerMapOnCrewStart()
                s0 = 0
                globals[79] = s0
                s0 = 4
                globals[80] = s0
                s0 = 4
                globals[78] = s0
                return
            case 224:
                try prepareCrewForMap()
                return
            case 228:
                s0 = globals[22]
                s1 = mission.map.getawayColumn
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                s0 = narrow32(s0 &- s1)
                s1 = 4
                s0 = narrow32(s0 &- s1)
                s1 = globals[76]
                s2 = globals[251]
                s3 = 14
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &- s1)
                s1 = s0
                l0 = s1
                if s0 <= 0 { pc = 292; continue }
                s0 = globals[76]
                s1 = globals[78]
                s2 = 1
                s1 = max(s1, s2)
                s0 = narrow32(s0 &+ s1)
                globals[76] = s0
                s0 = l0
                s1 = 15
                if s0 >= s1 { pc = 300; continue }
                s0 = globals[78]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[78] = s0
                pc = 300; continue
            case 292:
                s0 = globals[79]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[79] = s0
                pc = 300; continue
            case 300:
                s0 = globals[73]
                globals[77] = s0
                s0 = globals[79]
                s1 = 48
                if s0 <= s1 { pc = 359; continue }
                try prepareCrewForMap()
                return
            case 318:
                s0 = globals[72]
                s1 = globals[78]
                s0 = narrow32(s0 &- s1)
                globals[72] = s0
                s0 = globals[72]
                s1 = globals[22]
                s2 = mission.map.getawayColumn
                s3 = 48
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                s2 = 24
                s1 = narrow32(s1 &- s2)
                if s0 > s1 { pc = 359; continue }
                s0 = globals[107]
                s1 = 2
                s2 = -1
                try playSound(s0, s1, s2)
                s0 = 0
                globals[80] = s0
                pc = 359; continue
            case 359:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMissionCrew(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                if s0 != 0 { pc = 10; continue }
                return
            case 10:
                s0 = 0
                s1 = s0
                globals[75] = s1
                globals[74] = s0
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l1 = s0
                pc = 25; continue
            case 25:
                s0 = l1
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 50; continue }
                s0 = l1
                s0 = try nextItem(s0)
                s1 = l0
                try drawCrewMember(s0, s1)
                pc = 25; continue
            case 50:
                s0 = globals[80]
                s1 = 2
                if s0 == s1 { pc = 64; continue }
                s0 = globals[80]
                s1 = 3
                if s0 != s1 { pc = 113; continue }
                pc = 64; continue
            case 64:
                s0 = globals[143]
                s0 = try itemIterator(s0)
                l1 = s0
                pc = 71; continue
            case 71:
                s0 = l1
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 113; continue }
                s0 = l1
                s0 = try nextItem(s0)
                l2 = s0
                s0 = globals[144]
                s1 = l2
                s0 = try containsItem(s0, s1)
                if s0 != 0 { pc = 110; continue }
                s0 = l2
                s1 = 0
                try object(s0)[crew: .action] = s1
                s0 = l2
                s1 = l0
                try drawCrewMember(s0, s1)
                pc = 110; continue
            case 110:
                pc = 71; continue
            case 113:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMissionObjects(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.map.changedObjects
                s0 = try object(s0).data.count
                if s0 <= 0 { pc = 102; continue }
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 50; continue }
                s0 = mission.map.changedObjects
                s0 = try itemIterator(s0)
                l1 = s0
                pc = 23; continue
            case 23:
                s0 = l1
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 50; continue }
                s0 = l1
                s0 = try nextItem(s0)
                s1 = s0
                l2 = s1
                s1 = l0
                try drawMapObject(s0, s1)
                pc = 23; continue
            case 50:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 102; continue }
                s0 = mission.map.changedObjects
                s0 = try itemIterator(s0)
                l1 = s0
                pc = 63; continue
            case 63:
                s0 = l1
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 102; continue }
                s0 = l1
                s0 = try nextItem(s0)
                s1 = s0
                l2 = s1
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = 5
                s0 = narrow32(s0 &- s1)
                s1 = mission.routes.clock
                if s0 > s1 { pc = 99; continue }
                s0 = l2
                s1 = l0
                try drawMapObject(s0, s1)
                pc = 99; continue
            case 99:
                pc = 63; continue
            case 102:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMissionMap(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l10 = 0
        var l11 = 0
        var l12 = 0
        var l13 = 0
        var l14 = 0
        var l15 = 0
        var l16 = 0
        var l17 = 0
        var l18 = 0
        var l19 = 0
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var l5 = 0
        var l6 = 0
        var l7 = 0
        var l9 = 0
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
                s0 = globals[29]
                if s0 == 0 { pc = 1454; continue }
                s0 = 1
                globals[31] = s0
                s0 = mission.phaseCode
                if s0 != 0 { pc = 20; continue }
                s0 = 2
                pc = 21; continue
            case 20:
                s0 = 0
                pc = 21; continue
            case 21:
                l1 = s0
                s0 = globals[22]
                s0 = narrow32(0 &- s0)
                s1 = 48
                s0 = narrow32(s0 / (try divisor(s1)))
                s1 = s0
                l3 = s1
                s1 = globals[20]
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = globals[23]
                s0 = narrow32(0 &- s0)
                s1 = 48
                s0 = narrow32(s0 / (try divisor(s1)))
                s1 = s0
                l5 = s1
                s1 = globals[21]
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                s0 = 4
                s0 = try array(s0, "array")
                l9 = s0
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 567; continue }
                s0 = 0
                l11 = s0
                s0 = l5
                l12 = s0
                pc = 76; continue
            case 76:
                s0 = l12
                s1 = l6
                if s0 > s1 { pc = 567; continue }
                s0 = l3
                l13 = s0
                pc = 86; continue
            case 86:
                s0 = l13
                s1 = l4
                if s0 > s1 { pc = 561; continue }
                s0 = l13
                if s0 < 0 { pc = 555; continue }
                s0 = l13
                s1 = mission.map.width
                if s0 >= s1 { pc = 555; continue }
                s0 = l12
                if s0 < 0 { pc = 555; continue }
                s0 = l12
                s1 = mission.map.height
                if s0 >= s1 { pc = 555; continue }
                s0 = l13
                s1 = l12
                s2 = 0
                s0 = try mapTileSprite(s0, s1, s2)
                s1 = 12
                if s0 <= s1 { pc = 135; continue }
                pc = 555; continue
            case 135:
                s0 = l9
                s1 = 0
                s2 = l9
                s3 = 1
                s4 = l9
                s5 = 2
                s6 = l9
                s7 = 3
                s8 = 0
                (s6, s7, s8, s9) = (s8, s6, s7, s8)
                try store(s7, s8, narrow8(s9))
                (s4, s5, s6, s7) = (s6, s4, s5, s6)
                try store(s5, s6, narrow8(s7))
                (s2, s3, s4, s5) = (s4, s2, s3, s4)
                try store(s3, s4, narrow8(s5))
                try store(s0, s1, narrow8(s2))
                s0 = 0
                l7 = s0
                pc = 158; continue
            case 158:
                s0 = l7
                s1 = 4
                if s0 >= s1 { pc = 360; continue }
                s0 = l13
                s1 = globals[33]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l7
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l12
                s2 = globals[33]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l7
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s2 = 1
                s0 = try mapTileSprite(s0, s1, s2)
                s1 = s0
                l10 = s1
                s1 = 12
                if s0 <= s1 { pc = 354; continue }
                s0 = l7
                if s0 == 0 { pc = 209; continue }
                s0 = l7
                s1 = 2
                if s0 != s1 { pc = 227; continue }
                pc = 209; continue
            case 209:
                s0 = l10
                s1 = 14
                if s0 == s1 { pc = 223; continue }
                s0 = l10
                s1 = 15
                if s0 != s1 { pc = 227; continue }
                pc = 223; continue
            case 223:
                s0 = 13
                l10 = s0
                pc = 227; continue
            case 227:
                s0 = l7
                s1 = 1
                if s0 == s1 { pc = 239; continue }
                s0 = l7
                s1 = 3
                if s0 != s1 { pc = 257; continue }
                pc = 239; continue
            case 239:
                s0 = l10
                s1 = 17
                if s0 == s1 { pc = 253; continue }
                s0 = l10
                s1 = 18
                if s0 != s1 { pc = 257; continue }
                pc = 253; continue
            case 253:
                s0 = 16
                l10 = s0
                pc = 257; continue
            case 257:
                s0 = globals[28]
                s1 = l1
                s2 = l10
                s3 = globals[22]
                s4 = l13
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l12
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                s5 = l7
                s6 = 2
                if s5 != s6 { pc = 292; continue }
                s5 = 24
                pc = 293; continue
            case 292:
                s5 = 0
                pc = 293; continue
            case 293:
                s6 = l7
                if s6 != 0 { pc = 303; continue }
                s6 = 24
                pc = 304; continue
            case 303:
                s6 = 0
                pc = 304; continue
            case 304:
                s7 = l7
                s8 = 3
                if s7 != s8 { pc = 315; continue }
                s7 = 24
                pc = 316; continue
            case 315:
                s7 = 0
                pc = 316; continue
            case 316:
                s8 = l7
                s9 = 1
                if s8 != s9 { pc = 327; continue }
                s8 = 24
                pc = 328; continue
            case 327:
                s8 = 0
                pc = 328; continue
            case 328:
                try drawSpriteRegion(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                s0 = l9
                s1 = l7
                s2 = l9
                s3 = l7
                if s3 != 0 { pc = 346; continue }
                s3 = 3
                pc = 350; continue
            case 346:
                s3 = l7
                s4 = 1
                s3 = narrow32(s3 &- s4)
                pc = 350; continue
            case 350:
                s4 = 1
                (s2, s3, s4, s5) = (s4, s2, s3, s4)
                try store(s3, s4, narrow8(s5))
                try store(s0, s1, narrow8(s2))
                pc = 354; continue
            case 354:
                l7 = narrow32(l7 &+ (1))
                pc = 158; continue
            case 360:
                s0 = 0
                l7 = s0
                pc = 363; continue
            case 363:
                s0 = l7
                s1 = 4
                if s0 >= s1 { pc = 555; continue }
                s0 = l9
                s1 = l7
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 549; continue }
                s0 = l13
                s1 = globals[34]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l7
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l12
                s2 = globals[34]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l7
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s2 = 1
                s0 = try mapTileSprite(s0, s1, s2)
                s1 = s0
                l10 = s1
                s1 = 12
                if s0 > s1 { pc = 414; continue }
                pc = 446; continue
            case 414:
                s0 = l10
                s1 = 14
                if s0 == s1 { pc = 428; continue }
                s0 = l10
                s1 = 15
                if s0 != s1 { pc = 432; continue }
                pc = 428; continue
            case 428:
                s0 = 13
                l10 = s0
                pc = 432; continue
            case 432:
                s0 = l10
                s1 = 17
                if s0 == s1 { pc = 446; continue }
                s0 = l10
                s1 = 18
                if s0 != s1 { pc = 450; continue }
                pc = 446; continue
            case 446:
                s0 = 16
                l10 = s0
                pc = 450; continue
            case 450:
                s0 = globals[28]
                s1 = l1
                s2 = l10
                s3 = globals[22]
                s4 = l13
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l12
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                s5 = globals[34]
                s6 = 0
                s5 = try element(s5, s6)
                s6 = l7
                s5 = try element(s5, s6)
                s6 = -1
                if s5 != s6 { pc = 490; continue }
                s5 = 0
                pc = 492; continue
            case 490:
                s5 = 24
                pc = 492; continue
            case 492:
                s6 = globals[34]
                s7 = 0
                s6 = try element(s6, s7)
                s7 = l7
                s6 = try element(s6, s7)
                s7 = 1
                if s6 != s7 { pc = 508; continue }
                s6 = 0
                pc = 510; continue
            case 508:
                s6 = 24
                pc = 510; continue
            case 510:
                s7 = globals[34]
                s8 = 1
                s7 = try element(s7, s8)
                s8 = l7
                s7 = try element(s7, s8)
                s8 = -1
                if s7 != s8 { pc = 526; continue }
                s7 = 0
                pc = 528; continue
            case 526:
                s7 = 24
                pc = 528; continue
            case 528:
                s8 = globals[34]
                s9 = 1
                s8 = try element(s8, s9)
                s9 = l7
                s8 = try element(s8, s9)
                s9 = 1
                if s8 != s9 { pc = 544; continue }
                s8 = 0
                pc = 546; continue
            case 544:
                s8 = 24
                pc = 546; continue
            case 546:
                try drawSpriteRegion(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                pc = 549; continue
            case 549:
                l7 = narrow32(l7 &+ (1))
                pc = 363; continue
            case 555:
                l13 = narrow32(l13 &+ (1))
                pc = 86; continue
            case 561:
                l12 = narrow32(l12 &+ (1))
                pc = 76; continue
            case 567:
                s0 = l5
                l10 = s0
                pc = 571; continue
            case 571:
                s0 = l10
                s1 = l6
                if s0 > s1 { pc = 889; continue }
                s0 = l3
                l11 = s0
                pc = 581; continue
            case 581:
                s0 = l11
                s1 = l4
                if s0 > s1 { pc = 883; continue }
                s0 = l11
                if s0 < 0 { pc = 642; continue }
                s0 = l11
                s1 = mission.map.width
                if s0 >= s1 { pc = 642; continue }
                s0 = l10
                if s0 < 0 { pc = 642; continue }
                s0 = l10
                s1 = mission.map.height
                if s0 >= s1 { pc = 642; continue }
                s0 = mission.map.columns
                s1 = l11
                s0 = try element(s0, s1)
                s1 = l10
                s0 = try element(s0, s1)
                l2 = s0
                s0 = mission.phaseCode
                if s0 != 0 { pc = 654; continue }
                s0 = l2
                s1 = 12
                if s0 <= s1 { pc = 654; continue }
                s0 = 13
                l2 = s0
                pc = 654; continue
            case 642:
                s0 = 16
                l2 = s0
                s0 = mission.phaseCode
                if s0 != 0 { pc = 654; continue }
                s0 = 14
                l2 = s0
                pc = 654; continue
            case 654:
                s0 = l11
                s1 = l10
                s0 = try mapCoordinateKey(s0, s1)
                l12 = s0
                s0 = 0
                l13 = s0
                s0 = 0
                l14 = s0
                s0 = mission.map.objects
                s1 = l12
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 722; continue }
                s0 = mission.map.objects
                s1 = l12
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l13 = s1
                if s0 == 0 { pc = 719; continue }
                s0 = l13
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 1
                if s0 == s1 { pc = 715; continue }
                s0 = l13
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 2
                if s0 != s1 { pc = 719; continue }
                pc = 715; continue
            case 715:
                s0 = 1
                pc = 720; continue
            case 719:
                s0 = 0
                pc = 720; continue
            case 720:
                l14 = s0
                pc = 722; continue
            case 722:
                s0 = l14
                if s0 == 0 { pc = 733; continue }
                s0 = mission.phaseCode
                if s0 != 0 { pc = 792; continue }
                pc = 733; continue
            case 733:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 766; continue }
                s0 = globals[28]
                s1 = l1
                s2 = 13
                s3 = globals[22]
                s4 = l11
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l10
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 766; continue
            case 766:
                s0 = globals[28]
                s1 = l1
                s2 = l2
                s3 = globals[22]
                s4 = l11
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l10
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 792; continue
            case 792:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 864; continue }
                s0 = mission.map.links
                s1 = l12
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 864; continue }
                s0 = mission.remainingFee
                if s0 != 0 { pc = 864; continue }
                s0 = globals[28]
                s1 = l1
                s2 = 15
                s3 = mission.map.objects
                s4 = mission.map.links
                s5 = l12
                s4 = try mappedValue(s4, for: s5)
                s3 = try mappedValue(s3, for: s4)
                s3 = try object(s3)[map: .contents] ?? 0
                s2 = narrow32(s2 &+ s3)
                s2 = narrow8(s2)
                s3 = globals[22]
                s4 = l11
                s5 = 48
                s4 = narrow32(s4 &* s5)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[23]
                s5 = l10
                s6 = 48
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 864; continue
            case 864:
                s0 = l13
                if s0 == 0 { pc = 877; continue }
                s0 = l13
                s1 = globals[28]
                try drawMapObject(s0, s1)
                pc = 877; continue
            case 877:
                l11 = narrow32(l11 &+ (1))
                pc = 581; continue
            case 883:
                l10 = narrow32(l10 &+ (1))
                pc = 571; continue
            case 889:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 1454; continue }
                s0 = globals[28]
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l11 = s0
                pc = 917; continue
            case 917:
                s0 = l11
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 1442; continue }
                s0 = l11
                s0 = try nextItem(s0)
                s1 = s0
                l12 = s1
                s1 = l12
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                try object(s0).fields[263] = s1
                s0 = 0
                l13 = s0
                s0 = 0
                l14 = s0
                pc = 954; continue
            case 954:
                s0 = l14
                s1 = mission.routes.clock
                if s0 >= s1 { pc = 1439; continue }
                s0 = l14
                s1 = l12
                s1 = try object(s1)[crew: .route] ?? 0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 1439; continue }
                s0 = l12
                s1 = l14
                s0 = try crewRouteStep(s0, s1)
                s1 = s0
                l10 = s1
                s0 = try routeStepAction(s0)
                s1 = 1
                if s0 != s1 { pc = 1162; continue }
                s0 = l10
                s0 = try object(s0).routeStep.column
                s1 = l3
                if s0 < s1 { pc = 1162; continue }
                s0 = l10
                s0 = try object(s0).routeStep.column
                s1 = l4
                if s0 > s1 { pc = 1162; continue }
                s0 = l10
                s0 = try object(s0).routeStep.row
                s1 = l5
                if s0 < s1 { pc = 1162; continue }
                s0 = l10
                s0 = try object(s0).routeStep.row
                s1 = l6
                if s0 > s1 { pc = 1162; continue }
                s0 = globals[33]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l10
                s1 = try routeStepDirection(s1)
                s0 = try element(s0, s1)
                l15 = s0
                s0 = globals[33]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l10
                s1 = try routeStepDirection(s1)
                s0 = try element(s0, s1)
                l16 = s0
                s0 = globals[22]
                s1 = l10
                s1 = try object(s1).routeStep.column
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l17 = s0
                s0 = globals[23]
                s1 = l10
                s1 = try object(s1).routeStep.row
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l18 = s0
                s0 = globals[28]
                s1 = globals[68]
                s2 = l12
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = try element(s1, s2)
                try setColor(s0, rgb: s1)
                s0 = 0
                l19 = s0
                pc = 1103; continue
            case 1103:
                s0 = l19
                s1 = 48
                if s0 >= s1 { pc = 1162; continue }
                s0 = globals[28]
                s1 = l17
                s2 = 24
                s1 = narrow32(s1 &+ s2)
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s2 = l12
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = narrow32(s1 &+ s2)
                s2 = l19
                s3 = l15
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                s2 = l18
                s3 = 24
                s2 = narrow32(s2 &+ s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s3 = l12
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = narrow32(s2 &+ s3)
                s3 = l19
                s4 = l16
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                s3 = 4
                s4 = 4
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                l19 = narrow32(l19 &+ (4))
                pc = 1103; continue
            case 1162:
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 1433; continue }
                s0 = l12
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 != s1 { pc = 1433; continue }
                s0 = l10
                s0 = try routeStepAction(s0)
                s1 = 3
                if s0 == s1 { pc = 1216; continue }
                s0 = l10
                s0 = try routeStepAction(s0)
                s1 = 4
                if s0 != s1 { pc = 1388; continue }
                s0 = l12
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l10
                s1 = try routeStepMovement(s1)
                s0 = try element(s0, s1)
                s1 = 115
                if s0 != s1 { pc = 1388; continue }
                pc = 1216; continue
            case 1216:
                s0 = l13
                s1 = l10
                s1 = try object(s1).routeStep.packedFlags
                if s0 == s1 { pc = 1388; continue }
                s0 = l10
                s0 = try object(s0).routeStep.packedFlags
                l13 = s0
                s0 = l12
                s0 = try object(s0)[crew: .column] ?? 0
                l15 = s0
                s0 = l12
                s0 = try object(s0)[crew: .row] ?? 0
                l16 = s0
                s0 = l12
                s0 = try object(s0)[crew: .direction] ?? 0
                l17 = s0
                s0 = l12
                s1 = l10
                s1 = try object(s1).routeStep.column
                try object(s0)[crew: .column] = s1
                s0 = l12
                s1 = l10
                s1 = try object(s1).routeStep.row
                try object(s0)[crew: .row] = s1
                s0 = l12
                s1 = l10
                s1 = try routeStepDirection(s1)
                try object(s0)[crew: .direction] = s1
                s0 = l12
                s1 = l12
                s1 = try mapObjectFacingCrew(s1)
                try object(s0)[crew: .actionTarget] = s1
                s0 = l12
                s1 = l15
                try object(s0)[crew: .column] = s1
                s0 = l12
                s1 = l16
                try object(s0)[crew: .row] = s1
                s0 = l12
                s1 = l17
                try object(s0)[crew: .direction] = s1
                s0 = l12
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 1385; continue }
                s0 = l12
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .value] ?? 0
                if s0 == 0 { pc = 1385; continue }
                s0 = l12
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 <= 0 { pc = 1385; continue }
                s0 = mission.requiredLoot
                s1 = l12
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .value] ?? 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 1385; continue }
                s0 = l12
                s1 = s0
                s1 = try object(s1).fields[263] ?? 0
                s2 = globals[45]
                s3 = l12
                s3 = try object(s3)[crew: .actionTarget] ?? 0
                s3 = try object(s3)[map: .value] ?? 0
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0).fields[263] = s1
                pc = 1385; continue
            case 1385:
                pc = 1401; continue
            case 1388:
                s0 = l13
                s1 = l10
                s1 = try object(s1).routeStep.packedFlags
                if s0 == s1 { pc = 1401; continue }
                s0 = 0
                l13 = s0
                pc = 1401; continue
            case 1401:
                s0 = l10
                s0 = try object(s0).routeStep.column
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 1433; continue }
                s0 = l10
                s0 = try object(s0).routeStep.row
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 1433; continue }
                s0 = l12
                s1 = l12
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                try object(s0).fields[263] = s1
                pc = 1433; continue
            case 1433:
                l14 = narrow32(l14 &+ (1))
                pc = 954; continue
            case 1439:
                pc = 917; continue
            case 1442:
                s0 = globals[28]
                try drawMapControls(s0)
                s0 = globals[28]
                try drawMissionObjects(s0)
                pc = 1454; continue
            case 1454:
                s0 = globals[31]
                if s0 == 0 { pc = 1467; continue }
                s0 = globals[28]
                s1 = 0
                try drawCrewSelection(s0, s1)
                pc = 1467; continue
            case 1467:
                s0 = l0
                s1 = globals[27]
                s2 = 0
                s3 = 0
                s4 = globals[36]
                s3 = narrow32(s3 &- s4)
                s4 = 0
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                return
            default: throw Fault.game
            }
        }
    }

    func drawMissionLoading(_ a0: Int) throws {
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[168]
                if s0 != 0 { pc = 7; continue }
                return
            case 7:
                s0 = try localizedGlyphs(.loading)
                s1 = s0
                l1 = s1
                s0 = try object(s0).data.count
                s1 = globals[234]
                s0 = narrow32(s0 &* s1)
                l2 = s0
                s0 = globals[235]
                l3 = s0
                s0 = globals[166]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = l2
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                l4 = s0
                s0 = globals[167]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = l3
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                l5 = s0
                s0 = l0
                s1 = l4
                s2 = 8
                s1 = narrow32(s1 &- s2)
                s2 = l5
                s3 = 4
                s2 = narrow32(s2 &- s3)
                s3 = l2
                s4 = 16
                s3 = narrow32(s3 &+ s4)
                s4 = l3
                s5 = 8
                s4 = narrow32(s4 &+ s5)
                s5 = 1
                s6 = 11665470
                try drawPanel(s0, s1, s2, s3, s4, s5, s6)
                s0 = l0
                s1 = l1
                s2 = l4
                s3 = l5
                try drawGlyphs(s0, s1, s2, s3)
                s0 = 1
                globals[169] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func drawMapObjectMarker(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int) throws {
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
        var s5 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l1
                if s0 >= 0 { pc = 5; continue }
                return
            case 5:
                s0 = l0
                s1 = l5
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = l3
                s2 = l4
                s3 = 48
                s4 = 48
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = globals[239]
                s1 = l1
                s0 = try element(s0, s1)
                s0 = try object(s0).data.count
                l13 = s0
                s0 = 0
                l14 = s0
                pc = 33; continue
            case 33:
                s0 = l14
                s1 = l13
                if s0 >= s1 { pc = 184; continue }
                s0 = globals[239]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = l14
                s0 = try element(s0, s1)
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = 7
                s0 = narrow32(s0 &>> (s1 & 31))
                l7 = s0
                s0 = globals[239]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = l14
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = 7
                s0 = narrow32(s0 &>> (s1 & 31))
                l8 = s0
                s0 = globals[239]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = l14
                s2 = 2
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = 7
                s0 = narrow32(s0 &>> (s1 & 31))
                l9 = s0
                s0 = globals[239]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = l14
                s2 = 3
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = 7
                s0 = narrow32(s0 &>> (s1 & 31))
                l10 = s0
                s0 = 0
                l6 = s0
                pc = 113; continue
            case 113:
                s0 = l6
                s1 = l2
                if s0 >= s1 { pc = 155; continue }
                s0 = l7
                l11 = s0
                s0 = l9
                l12 = s0
                s0 = 47
                s1 = l10
                s0 = narrow32(s0 &- s1)
                l7 = s0
                s0 = 47
                s1 = l8
                s0 = narrow32(s0 &- s1)
                l9 = s0
                s0 = l11
                l8 = s0
                s0 = l12
                l10 = s0
                l6 = narrow32(l6 &+ (1))
                pc = 113; continue
            case 155:
                s0 = l0
                s1 = l3
                s2 = l7
                s1 = narrow32(s1 &+ s2)
                s2 = l4
                s3 = l8
                s2 = narrow32(s2 &+ s3)
                s3 = l9
                s4 = l7
                s3 = narrow32(s3 &- s4)
                s4 = l10
                s5 = l8
                s4 = narrow32(s4 &- s5)
                try drawRect(s0, x: s1, y: s2, width: s3, height: s4)
                l14 = narrow32(l14 &+ (4))
                pc = 33; continue
            case 184:
                return
            default: throw Fault.game
            }
        }
    }

    func drawCrewMember(_ a0: Int, _ a1: Int) throws {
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
        var s4 = 0
        var s5 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l2 = s0
                s0 = 0
                l3 = s0
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 63; continue }
                s0 = l0
                s0 = try object(s0).fields[261] ?? 0
                if s0 > 0 { pc = 63; continue }
                s0 = globals[33]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[crew: .direction] ?? 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1).fields[259] ?? 0
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s2 = 12
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &* s1)
                l2 = s0
                s0 = globals[33]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[crew: .direction] ?? 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1).fields[259] ?? 0
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s2 = 12
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &* s1)
                l3 = s0
                pc = 63; continue
            case 63:
                s0 = l0
                s0 = try hasActiveCrewAction(s0)
                if s0 == 0 { pc = 129; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 129; continue }
                s0 = globals[33]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[crew: .direction] ?? 0
                s0 = try element(s0, s1)
                s1 = globals[252]
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .kind] ?? 0
                s1 = try element(s1, s2)
                s2 = 6
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &* s1)
                l2 = s0
                s0 = globals[33]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[crew: .direction] ?? 0
                s0 = try element(s0, s1)
                s1 = globals[252]
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .kind] ?? 0
                s1 = try element(s1, s2)
                s2 = 6
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &* s1)
                l3 = s0
                pc = 129; continue
            case 129:
                s0 = globals[22]
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l2
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = globals[23]
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l3
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 481; continue }
                s0 = mission.map.getawayColumn
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                if s0 != s1 { pc = 232; continue }
                s0 = mission.map.getawayRow
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                if s0 != s1 { pc = 232; continue }
                s0 = l2
                if s0 != 0 { pc = 213; continue }
                s0 = l3
                if s0 != 0 { pc = 213; continue }
                s0 = l0
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 != 0 { pc = 212; continue }
                s0 = l4
                s1 = l5
                s2 = 48
                s3 = 48
                try layoutMenuTouchRegions(s0, s1, s2, s3)
                pc = 212; continue
            case 212:
                return
            case 213:
                s0 = l3
                if s0 >= 0 { pc = 224; continue }
                s0 = 1
                globals[75] = s0
                pc = 232; continue
            case 224:
                s0 = l3
                if s0 <= 0 { pc = 232; continue }
                s0 = 1
                globals[74] = s0
                pc = 232; continue
            case 232:
                s0 = mission.map.getawayColumn
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = globals[33]
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 != s1 { pc = 293; continue }
                s0 = mission.map.getawayRow
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = globals[33]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 != s1 { pc = 293; continue }
                s0 = l3
                if s0 >= 0 { pc = 285; continue }
                s0 = 1
                globals[74] = s0
                pc = 293; continue
            case 285:
                s0 = l3
                if s0 <= 0 { pc = 293; continue }
                s0 = 1
                globals[75] = s0
                pc = 293; continue
            case 293:
                s0 = l1
                s1 = 1
                s2 = l0
                s2 = try object(s2).fields[261] ?? 0
                if s2 <= 0 { pc = 350; continue }
                s2 = globals[38]
                s3 = 15
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                s3 = globals[38]
                s4 = 14
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                if s2 != s3 { pc = 332; continue }
                s2 = globals[38]
                s3 = 14
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                pc = 399; continue
            case 332:
                s2 = globals[38]
                s3 = 15
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[crew: .direction] ?? 0
                s4 = 2
                s3 = narrow32(s3 &<< (s4 & 31))
                s2 = narrow32(s2 &+ s3)
                pc = 399; continue
            case 350:
                s2 = globals[38]
                s3 = l0
                s3 = try object(s3)[crew: .action] ?? 0
                s4 = 4
                if s3 != s4 { pc = 382; continue }
                s3 = globals[146]
                s4 = l0
                s4 = try object(s4)[crew: .equipment] ?? 0
                s5 = l0
                s5 = try object(s5).fields[269] ?? 0
                s4 = try element(s4, s5)
                s4 = try toolIndex(s4)
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                pc = 386; continue
            case 382:
                s3 = l0
                s3 = try object(s3)[crew: .action] ?? 0
                pc = 386; continue
            case 386:
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3).fields[259] ?? 0
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[crew: .direction] ?? 0
                s4 = 2
                s3 = narrow32(s3 &<< (s4 & 31))
                s2 = narrow32(s2 &+ s3)
                pc = 399; continue
            case 399:
                s3 = l4
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 689; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 != s1 { pc = 689; continue }
                s0 = l1
                s1 = 1
                s2 = 7
                s3 = l4
                s4 = l5
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l4
                s1 = l5
                s2 = 48
                s3 = 48
                try layoutMenuTouchRegions(s0, s1, s2, s3)
                s0 = 2
                s1 = 4
                s2 = globals[167]
                s3 = globals[251]
                s4 = 24
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[251]
                s4 = 24
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = globals[251]
                s5 = 24
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                try setTouchRegion(s0, s1, s2, s3, s4)
                return
            case 481:
                l4 = narrow32(l4 &+ (1))
                l5 = narrow32(l5 &+ (1))
                s0 = l1
                s1 = 50
                s2 = l0
                s2 = try object(s2)[crew: .direction] ?? 0
                s3 = l4
                s4 = l0
                s4 = try object(s4)[crew: .id] ?? 0
                s3 = narrow32(s3 &+ s4)
                s4 = l5
                s5 = l0
                s5 = try object(s5)[crew: .id] ?? 0
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 689; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 != s1 { pc = 689; continue }
                s0 = globals[90]
                s1 = 6
                if s0 <= s1 { pc = 689; continue }
                s0 = l0
                s0 = try object(s0).fields[260] ?? 0
                if s0 != 0 { pc = 689; continue }
                l4 = narrow32(l4 &+ (-3))
                l5 = narrow32(l5 &+ (-3))
                s0 = l1
                s1 = 51
                s2 = mission.crew.selectedMember
                s2 = try object(s2)[crew: .id] ?? 0
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s3 = l4
                s4 = 24
                s3 = narrow32(s3 &+ s4)
                s4 = 3
                s3 = narrow32(s3 &- s4)
                s4 = l0
                s4 = try object(s4)[crew: .id] ?? 0
                s3 = narrow32(s3 &+ s4)
                s4 = l5
                s5 = 24
                s4 = narrow32(s4 &+ s5)
                s5 = 3
                s4 = narrow32(s4 &- s5)
                s5 = l0
                s5 = try object(s5)[crew: .id] ?? 0
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l4
                s1 = 24
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &- s1)
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                s0 = narrow32(s0 &+ s1)
                s1 = l5
                s2 = 24
                s1 = narrow32(s1 &+ s2)
                s2 = 3
                s1 = narrow32(s1 &- s2)
                s2 = l0
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = narrow32(s1 &+ s2)
                s2 = 10
                s3 = 10
                try layoutMenuTouchRegions(s0, s1, s2, s3)
                s0 = 2
                s1 = 4
                s2 = globals[167]
                s3 = globals[251]
                s4 = 24
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[251]
                s4 = 24
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = globals[251]
                s5 = 24
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                try setTouchRegion(s0, s1, s2, s3, s4)
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 689; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 689; continue }
                s0 = mission.crew.selectedMember
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                try object(s0).fields[263] = s1
                pc = 689; continue
            case 689:
                return
            default: throw Fault.game
            }
        }
    }
}
