import Foundation

extension Game {
    func enterPlanning() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 1
                try loadSceneSprites(s0)
                s0 = globals[107]
                s1 = 1
                s2 = -1
                try playSound(s0, s1, s2)
                s0 = 0
                globals[157] = s0
                s0 = 0
                globals[114] = s0
                s0 = 999999
                globals[126] = s0
                s0 = -1
                mission.crew.selectedIndex = s0
                s0 = 0
                mission.phaseCode = s0
                s0 = mission.crew.members
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try removeItem(s0, s1)
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                if s0 <= 0 { pc = 62; continue }
                s0 = -1
                try selectMissionCrew(s0)
                pc = 66; continue
            case 62:
                s0 = 0
                mission.crew.selectedMember = s0
                pc = 66; continue
            case 66:
                s0 = mission.map.getawayColumn
                s1 = mission.map.getawayRow
                s2 = 1
                s3 = 0
                s4 = 0
                try positionMapViewport(s0, s1, s2, s3, s4)
                try layoutMapControls()
                s0 = 1
                globals[97] = s0
                s0 = 1
                globals[29] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func prepareCrewForMap() throws {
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
        var s6 = 0
        var s7 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                globals[157] = s0
                s0 = 0
                globals[80] = s0
                s0 = globals[69]
                s1 = 5
                if s0 != s1 { pc = 49; continue }
                s0 = mission.crew.members
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try removeItem(s0, s1)
                s0 = 36
                s1 = 0
                s2 = 155
                s3 = 0
                s4 = values([126], "array")
                s5 = 142
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 49:
                s0 = globals[69]
                s1 = 4
                if s0 != s1 { pc = 77; continue }
                s0 = mission.crew.members
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try removeItem(s0, s1)
                s0 = 153
                globals[151] = s0
                pc = 440; continue
            case 77:
                s0 = globals[69]
                s1 = 2
                if s0 != s1 { pc = 157; continue }
                s0 = globals[143]
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try containsItem(s0, s1)
                if s0 == 0 { pc = 114; continue }
                s0 = mission.crew.members
                s0 = try object(s0).data.isEmpty ? 1 : 0
                if s0 != 0 { pc = 114; continue }
                s0 = 157
                l0 = s0
                pc = 118; continue
            case 114:
                s0 = 154
                l0 = s0
                pc = 118; continue
            case 118:
                s0 = 36
                s1 = values([48, 0], "[B")
                s2 = l0
                s3 = 0
                s4 = values([126], "array")
                s5 = 142
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = globals[107]
                s1 = 4
                s2 = 1
                try playSound(s0, s1, s2)
                return
            case 157:
                s0 = 0
                l0 = s0
                s0 = 0
                l1 = s0
                pc = 161; continue
            case 161:
                s0 = l1
                s1 = mission.crew.members
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 273; continue }
                s0 = mission.crew.members
                s1 = l1
                s0 = try element(s0, s1)
                l2 = s0
                s0 = l0
                s1 = l2
                s1 = try object(s1)[crew: .loot] ?? 0
                s2 = 1
                s1 = try element(s1, s2)
                s2 = globals[45]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &* s2)
                s2 = l2
                s2 = try object(s2)[crew: .loot] ?? 0
                s3 = 2
                s2 = try element(s2, s3)
                s3 = globals[45]
                s4 = 2
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                s2 = l2
                s2 = try object(s2)[crew: .loot] ?? 0
                s3 = 3
                s2 = try element(s2, s3)
                s3 = globals[45]
                s4 = 3
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                s2 = l2
                s2 = try object(s2)[crew: .loot] ?? 0
                s3 = 4
                s2 = try element(s2, s3)
                s3 = globals[45]
                s4 = 4
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                s2 = l2
                s2 = try object(s2)[crew: .loot] ?? 0
                s3 = 5
                s2 = try element(s2, s3)
                s3 = globals[45]
                s4 = 5
                s3 = try element(s3, s4)
                s4 = 0
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                l0 = s0
                s0 = l2
                try clearCrewLoot(s0)
                s0 = l2
                try updateCrewEquipmentWeight(s0)
                l1 = narrow32(l1 &+ (1))
                pc = 161; continue
            case 273:
                s0 = mission.crew.members
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try removeItem(s0, s1)
                s0 = 0
                l1 = s0
                s0 = l0
                if s0 <= 0 { pc = 434; continue }
                s0 = globals[69]
                s1 = 3
                if s0 != s1 { pc = 304; continue }
                s0 = l0
                s1 = globals[32]
                s0 = narrow32(s0 &- s1)
                l0 = s0
                pc = 304; continue
            case 304:
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l2 = s0
                pc = 313; continue
            case 313:
                s0 = l2
                if s0 < 0 { pc = 352; continue }
                s0 = mission.crew.members
                s1 = l2
                s0 = try element(s0, s1)
                l3 = s0
                s0 = l1
                s1 = l0
                s2 = globals[44]
                s3 = l3
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &* s2)
                s2 = 100
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                l2 = narrow32(l2 &+ (-1))
                pc = 313; continue
            case 352:
                s0 = globals[149]
                s1 = l0
                s2 = l1
                s1 = narrow32(s1 &- s2)
                s0 = narrow32(s0 &+ s1)
                globals[149] = s0
                s0 = globals[32]
                if s0 <= 0 { pc = 374; continue }
                s0 = 151
                pc = 377; continue
            case 374:
                s0 = 150
                pc = 377; continue
            case 377:
                globals[151] = s0
                s0 = 3
                s0 = try array(s0, "array")
                s1 = s0
                s2 = 0
                s3 = make("Integer")
                s4 = s3
                s5 = 100
                s6 = l0
                s5 = narrow32(s5 &* s6)
                s6 = mission.availableLoot
                s7 = 0
                s6 = try element(s6, s7)
                s5 = narrow32(s5 / (try divisor(s6)))
                try object(s4).number = s5
                try store(s1, s2, s3)
                s1 = s0
                s2 = 1
                s3 = make("Integer")
                s4 = s3
                s5 = l0
                try object(s4).number = s5
                try store(s1, s2, s3)
                s1 = s0
                s2 = 2
                s3 = make("Integer")
                s4 = s3
                s5 = l0
                s6 = l1
                s5 = narrow32(s5 &- s6)
                try object(s4).number = s5
                try store(s1, s2, s3)
                globals[152] = s0
                pc = 440; continue
            case 434:
                s0 = 152
                globals[151] = s0
                pc = 440; continue
            case 440:
                s0 = 3
                globals[168] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func applyPlannedAction(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l2 = s0
                pc = 7; continue
            case 7:
                s0 = l2
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 224; continue }
                s0 = l2
                s0 = try nextItem(s0)
                s1 = s0
                l3 = s1
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 == s1 { pc = 221; continue }
                s0 = l3
                s0 = try object(s0)[crew: .route] ?? 0
                s0 = try object(s0).data.count
                s1 = mission.routes.clock
                if s0 > s1 { pc = 72; continue }
                s0 = l3
                s1 = l3
                s1 = try object(s1)[crew: .route] ?? 0
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = l3
                s1 = 1
                try restoreCrewRoutePosition(s0, s1)
                pc = 7; continue
            case 72:
                s0 = l3
                s1 = mission.routes.clock
                try object(s0).fields[264] = s1
                s0 = l3
                s1 = 1
                try restoreCrewRoutePosition(s0, s1)
                s0 = l3
                s0 = try object(s0)[crew: .action] ?? 0
                if s0 == 0 { pc = 221; continue }
                s0 = l3
                s1 = mission.routes.clock
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = l3
                s1 = 1
                try restoreCrewRoutePosition(s0, s1)
                s0 = l3
                s0 = try object(s0)[crew: .action] ?? 0
                l4 = s0
                s0 = l3
                s1 = mission.routes.clock
                try object(s0).fields[264] = s1
                s0 = l3
                s1 = 1
                try restoreCrewRoutePosition(s0, s1)
                s0 = l3
                s1 = l1
                try object(s0).fields[260] = s1
                s0 = l3
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 190; continue }
                s0 = globals[19]
                s1 = globals[126]
                s0 = actionForKey(s1)
                s1 = 1
                if s0 != s1 { pc = 190; continue }
                s0 = l3
                s1 = s0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = globals[33]
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l3
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .column] = s1
                s0 = l3
                s1 = s0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = globals[33]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l3
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .row] = s1
                pc = 190; continue
            case 190:
                s0 = l3
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 4
                if s0 != s1 { pc = 204; continue }
                s0 = l4
                s1 = 4
                if s0 != s1 { pc = 218; continue }
                pc = 204; continue
            case 204:
                s0 = l3
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 3
                if s0 != s1 { pc = 221; continue }
                s0 = l4
                s1 = 3
                if s0 == s1 { pc = 221; continue }
                pc = 218; continue
            case 218:
                try invalidateMissionMap()
                pc = 221; continue
            case 221:
                pc = 7; continue
            case 224:
                try refreshPlannedObjects()
                return
            default: throw Fault.game
            }
        }
    }

    func markCrewRouteTile(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l4 = 0
        var l5 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 152; continue }
                s0 = 0
                l1 = s0
                s0 = 0
                l2 = s0
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 62; continue }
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
                l1 = s0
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
                l2 = s0
                pc = 62; continue
            case 62:
                s0 = globals[22]
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l1
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                s0 = globals[23]
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l2
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                s0 = globals[28]
                s1 = globals[68]
                s2 = l0
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = try element(s1, s2)
                try setColor(s0, rgb: s1)
                s0 = globals[28]
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[18]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = globals[28]
                s1 = l4
                s2 = 24
                s1 = narrow32(s1 &+ s2)
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s2 = l0
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = narrow32(s1 &+ s2)
                s2 = l5
                s3 = 24
                s2 = narrow32(s2 &+ s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s3 = l0
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = narrow32(s2 &+ s3)
                s3 = 4
                s4 = 4
                try fillRect(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 152; continue
            case 152:
                return
            default: throw Fault.game
            }
        }
    }

    func updatePlannedExplosions() throws {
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
        var s6 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.map.changedObjects
                s0 = try object(s0).data.count
                if s0 <= 0 { pc = 259; continue }
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 259; continue }
                s0 = mission.map.changedObjects
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 23; continue
            case 23:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 259; continue }
                s0 = l0
                s0 = try nextItem(s0)
                s1 = s0
                l1 = s1
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 256; continue }
                s0 = l1
                s1 = s0
                s1 = try object(s1)[map: .contents] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[map: .contents] = s1
                s0 = l1
                s0 = try object(s0)[map: .contents] ?? 0
                s1 = 12
                if s0 < s1 { pc = 256; continue }
                s0 = l1
                s1 = 0
                try object(s0)[map: .contents] = s1
                s0 = l1
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 < 0 { pc = 256; continue }
                s0 = l1
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s2 = narrow8(s2)
                try store(s0, s1, narrow8(s2))
                s0 = l1
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 243; continue }
                s0 = l1
                s0 = try object(s0)[map: .column] ?? 0
                s1 = l1
                s1 = try object(s1)[map: .row] ?? 0
                s2 = 0
                s3 = 0
                s4 = 0
                s5 = l1
                s5 = try object(s5)[map: .value] ?? 0
                s6 = 114
                if s5 != s6 { pc = 129; continue }
                s5 = 1
                pc = 130; continue
            case 129:
                s5 = 0
                pc = 130; continue
            case 130:
                s6 = 0
                try applyExplosionToNearbyObjects(s0, s1, s2, s3, s4, s5, s6)
                s0 = l1
                s0 = try object(s0)[map: .value] ?? 0
                s1 = 114
                if s0 != s1 { pc = 172; continue }
                s0 = l1
                s0 = try object(s0)[map: .column] ?? 0
                s1 = l1
                s1 = try object(s1)[map: .row] ?? 0
                s2 = 0
                s3 = 0
                s4 = 0
                s5 = l1
                s5 = try object(s5)[map: .value] ?? 0
                s6 = 114
                if s5 != s6 { pc = 167; continue }
                s5 = 1
                pc = 168; continue
            case 167:
                s5 = 0
                pc = 168; continue
            case 168:
                s6 = 1
                try applyExplosionToNearbyObjects(s0, s1, s2, s3, s4, s5, s6)
                pc = 172; continue
            case 172:
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l2 = s0
                pc = 179; continue
            case 179:
                s0 = l2
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 239; continue }
                s0 = l2
                s0 = try nextItem(s0)
                s1 = s0
                l3 = s1
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = l1
                s1 = try object(s1)[map: .column] ?? 0
                s0 = narrow32(s0 &- s1)
                s0 = absolute32(s0)
                s1 = 1
                if s0 > s1 { pc = 236; continue }
                s0 = l3
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = l1
                s1 = try object(s1)[map: .row] ?? 0
                s0 = narrow32(s0 &- s1)
                s0 = absolute32(s0)
                s1 = 1
                if s0 > s1 { pc = 236; continue }
                s0 = l3
                s1 = 10
                try object(s0).fields[261] = s1
                pc = 236; continue
            case 236:
                pc = 179; continue
            case 239:
                s0 = 1
                globals[29] = s0
                pc = 243; continue
            case 243:
                s0 = l1
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 >= 0 { pc = 256; continue }
                s0 = 0
                globals[36] = s0
                pc = 256; continue
            case 256:
                pc = 23; continue
            case 259:
                return
            default: throw Fault.game
            }
        }
    }

    func refreshPlannedObjects() throws {
        var l0 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.map.changedObjects
                s0 = try object(s0).data.count
                if s0 <= 0 { pc = 59; continue }
                s0 = mission.phaseCode
                if s0 != 0 { pc = 59; continue }
                s0 = mission.map.changedObjects
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 22; continue
            case 22:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 59; continue }
                s0 = l0
                s0 = try nextItem(s0)
                s1 = s0
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = mission.routes.clock
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                if s0 != s1 { pc = 56; continue }
                try invalidateMissionMap()
                pc = 56; continue
            case 56:
                pc = 22; continue
            case 59:
                return
            default: throw Fault.game
            }
        }
    }

    func invalidateMissionMap() throws {
        globals[29] = 1
        if busy != 0 { globals[30] = 1 }
    }

    func centerMapOnCrewStart() throws {
        try positionMapViewport(mission.map.getawayColumn, mission.map.getawayRow, 1, 0, 0)
    }

    func positionMapViewport(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        var l5 = 0
        var l6 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[22]
                l5 = s0
                s0 = globals[23]
                l6 = s0
                s0 = mission.map.width
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = globals[16]
                if s0 > s1 { pc = 40; continue }
                s0 = globals[16]
                s1 = globals[20]
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                globals[22] = s0
                pc = 209; continue
            case 40:
                s0 = l4
                if s0 == 0 { pc = 56; continue }
                s0 = globals[22]
                s1 = l0
                s0 = narrow32(s0 &- s1)
                globals[22] = s0
                pc = 156; continue
            case 56:
                s0 = l2
                if s0 == 0 { pc = 80; continue }
                s0 = 48
                s1 = l0
                s0 = narrow32(s0 &* s1)
                s0 = narrow32(0 &- s0)
                s1 = globals[16]
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                s0 = narrow32(s0 &- s1)
                globals[22] = s0
                pc = 156; continue
            case 80:
                s0 = globals[22]
                s1 = 48
                s2 = l0
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[16]
                s2 = 72
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 128; continue }
                s0 = globals[22]
                s1 = mission.map.width
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s2 = globals[16]
                s1 = narrow32(s1 &- s2)
                s1 = narrow32(0 &- s1)
                if s0 <= s1 { pc = 128; continue }
                s0 = 48
                s1 = l0
                s0 = narrow32(s0 &* s1)
                s0 = narrow32(0 &- s0)
                s1 = 48
                s0 = narrow32(s0 &+ s1)
                globals[22] = s0
                pc = 156; continue
            case 128:
                s0 = globals[22]
                s1 = 48
                s2 = l0
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                if s0 >= s1 { pc = 156; continue }
                s0 = 48
                s1 = l0
                s0 = narrow32(s0 &* s1)
                s1 = globals[16]
                s2 = 96
                s1 = narrow32(s1 &- s2)
                s0 = narrow32(s0 &- s1)
                s0 = narrow32(0 &- s0)
                globals[22] = s0
                pc = 156; continue
            case 156:
                s0 = l5
                s1 = globals[22]
                if s0 == s1 { pc = 209; continue }
                s0 = l3
                if s0 == 0 { pc = 185; continue }
                s0 = 48
                s1 = l0
                s0 = narrow32(s0 &* s1)
                s0 = narrow32(0 &- s0)
                s1 = globals[16]
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                s0 = narrow32(s0 &- s1)
                globals[22] = s0
                pc = 185; continue
            case 185:
                s0 = globals[22]
                s1 = mission.map.width
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s2 = globals[16]
                s1 = narrow32(s1 &- s2)
                s1 = narrow32(0 &- s1)
                s0 = max(s0, s1)
                s1 = 0
                s0 = min(s0, s1)
                globals[22] = s0
                pc = 209; continue
            case 209:
                s0 = mission.map.height
                s1 = 48
                s0 = narrow32(s0 &* s1)
                s1 = globals[18]
                if s0 >= s1 { pc = 239; continue }
                s0 = globals[18]
                s1 = globals[21]
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                globals[23] = s0
                pc = 408; continue
            case 239:
                s0 = l4
                if s0 == 0 { pc = 255; continue }
                s0 = globals[23]
                s1 = l1
                s0 = narrow32(s0 &- s1)
                globals[23] = s0
                pc = 355; continue
            case 255:
                s0 = l2
                if s0 == 0 { pc = 279; continue }
                s0 = 48
                s1 = l1
                s0 = narrow32(s0 &* s1)
                s0 = narrow32(0 &- s0)
                s1 = globals[18]
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                s0 = narrow32(s0 &- s1)
                globals[23] = s0
                pc = 355; continue
            case 279:
                s0 = globals[23]
                s1 = 48
                s2 = l1
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[18]
                s2 = 72
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 327; continue }
                s0 = globals[23]
                s1 = mission.map.height
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s2 = globals[18]
                s1 = narrow32(s1 &- s2)
                s1 = narrow32(0 &- s1)
                if s0 <= s1 { pc = 327; continue }
                s0 = 48
                s1 = l1
                s0 = narrow32(s0 &* s1)
                s0 = narrow32(0 &- s0)
                s1 = 48
                s0 = narrow32(s0 &+ s1)
                globals[23] = s0
                pc = 355; continue
            case 327:
                s0 = globals[23]
                s1 = 48
                s2 = l1
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                if s0 >= s1 { pc = 355; continue }
                s0 = 48
                s1 = l1
                s0 = narrow32(s0 &* s1)
                s1 = globals[18]
                s2 = 96
                s1 = narrow32(s1 &- s2)
                s0 = narrow32(s0 &- s1)
                s0 = narrow32(0 &- s0)
                globals[23] = s0
                pc = 355; continue
            case 355:
                s0 = l6
                s1 = globals[23]
                if s0 == s1 { pc = 408; continue }
                s0 = l3
                if s0 == 0 { pc = 384; continue }
                s0 = 48
                s1 = l1
                s0 = narrow32(s0 &* s1)
                s0 = narrow32(0 &- s0)
                s1 = globals[18]
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                s1 = 24
                s0 = narrow32(s0 &- s1)
                globals[23] = s0
                pc = 384; continue
            case 384:
                s0 = globals[23]
                s1 = mission.map.height
                s2 = 48
                s1 = narrow32(s1 &* s2)
                s2 = globals[18]
                s1 = narrow32(s1 &- s2)
                s1 = narrow32(0 &- s1)
                s0 = max(s0, s1)
                s1 = 0
                s0 = min(s0, s1)
                globals[23] = s0
                pc = 408; continue
            case 408:
                s0 = l5
                s1 = globals[22]
                if s0 != s1 { pc = 424; continue }
                s0 = l6
                s1 = globals[23]
                if s0 == s1 { pc = 430; continue }
                pc = 424; continue
            case 424:
                try layoutMapControls()
                try invalidateMissionMap()
                pc = 430; continue
            case 430:
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func mapObjectFacingCrew(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = globals[33]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l0
                s2 = try object(s2)[crew: .direction] ?? 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                s0 = l0
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = globals[33]
                s2 = 1
                s1 = try element(s1, s2)
                s2 = l0
                s2 = try object(s2)[crew: .direction] ?? 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l2 = s0
                s0 = l1
                s1 = l2
                s0 = try mapCoordinateKey(s0, s1)
                l3 = s0
                s0 = mission.map.objects
                s1 = l3
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 80; continue }
                s0 = mission.map.objects
                s1 = l3
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l4 = s1
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 6
                if s0 != s1 { pc = 77; continue }
                s0 = mission.remainingFee
                if s0 <= 0 { pc = 77; continue }
                s0 = 0
                return s0
            case 77:
                s0 = l4
                return s0
            case 80:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func isMapObjectUnavailable(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l1 = s0
                s0 = mission.phaseCode
                if s0 != 0 { pc = 43; continue }
                s0 = l0
                s0 = try object(s0)[map: .workProgress] ?? 0
                if s0 <= 0 { pc = 67; continue }
                s0 = l0
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = mission.routes.clock
                if s0 > s1 { pc = 67; continue }
                s0 = globals[252]
                s1 = l0
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 4
                s0 = try bitIsSet(s0, s1)
                l1 = s0
                pc = 67; continue
            case 43:
                s0 = l0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 67; continue }
                s0 = globals[252]
                s1 = l0
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 4
                s0 = try bitIsSet(s0, s1)
                l1 = s0
                pc = 67; continue
            case 67:
                s0 = l1
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func handleMissionMenuSelection() throws -> Int {
        var l0 = 0
        var l1 = 0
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
                s0 = 1
                globals[29] = s0
                s0 = globals[218]
                if s0 != 0 { pc = 12; continue }
                s0 = 0
                return s0
            case 12:
                s0 = globals[218]
                l0 = s0
                s0 = globals[217]
                switch s0 {
                case 2: pc = 225
                case 8: pc = 360
                case 17: pc = 920
                case 32: pc = 96
                case 35: pc = 84
                case 36, 39: pc = 108
                default: pc = 1012
                }
                continue
            case 84:
                saveRemainingAttempts()
                try restoreMissionSetup()
                s0 = 3
                globals[168] = s0
                s0 = 1
                return s0
            case 96:
                deleteCampaignSave()
                s0 = 0
                globals[130] = s0
                try openHighScores()
                s0 = 1
                return s0
            case 108:
                s0 = globals[163]
                if s0 <= 0 { pc = 191; continue }
                s0 = globals[108]
                if s0 <= 0 { pc = 150; continue }
                s0 = globals[163]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow8(s0)
                globals[163] = s0
                s0 = 1
                s0 = try array(s0, "array")
                s1 = s0
                s2 = 0
                s3 = make("Integer")
                s4 = s3
                s5 = globals[163]
                try object(s4).number = s5
                try store(s1, s2, s3)
                l1 = s0
                pc = 168; continue
            case 150:
                s0 = 1
                s0 = try array(s0, "array")
                s1 = s0
                s2 = 0
                s3 = make("Short")
                s4 = s3
                s5 = 257
                try object(s4).number = s5
                try store(s1, s2, s3)
                l1 = s0
                pc = 168; continue
            case 168:
                s0 = 35
                s1 = 0
                s2 = 158
                s3 = l1
                s4 = values([126], "array")
                s5 = 191
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 191:
                s0 = 32
                s1 = values([5, 6], "[B")
                s2 = 162
                s3 = 0
                s4 = values([126], "array")
                s5 = 163
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 225:
                s0 = l0
                s0 = try object(s0).number
                switch s0 {
                case 117: pc = 302
                case 118: pc = 308
                case 119: pc = 357
                case 120: pc = 295
                case 121: pc = 268
                default: pc = 357
                }
                continue
            case 268:
                s0 = mission.crew.selectedMember
                try clearCrewRoute(s0)
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 1
                s3 = 0
                s4 = 0
                try positionMapViewport(s0, s1, s2, s3, s4)
                pc = 1012; continue
            case 295:
                s0 = 3
                globals[168] = s0
                pc = 1012; continue
            case 302:
                try updateCrewOnMap()
                pc = 1012; continue
            case 308:
                s0 = mission.crew.selectedMember
                s1 = s0
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                s2 = mission.crew.selectedMember
                s2 = try crewEquipmentWeight(s2)
                s1 = narrow32(s1 &- s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .carriedWeight] = s1
                s0 = mission.crew.selectedMember
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                try object(s0).fields[263] = s1
                s0 = mission.crew.selectedMember
                s1 = 0
                try clearCrewEquipment(s0, s1)
                s0 = mission.crew.selectedMember
                s1 = mission.crew.selectedMember
                s1 = try object(s1).fields[263] ?? 0
                try object(s0)[crew: .carriedWeight] = s1
                pc = 357; continue
            case 357:
                pc = 1012; continue
            case 360:
                s0 = try crewAtSelectedIndex()
                l1 = s0
                s0 = l0
                s0 = try parseSignedByte(s0)
                l2 = s0
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 898; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try isMapObjectUnavailable(s0)
                l3 = s0
                s0 = l2
                if s0 != 0 { pc = 424; continue }
                s0 = l3
                if s0 == 0 { pc = 424; continue }
                s0 = mission.routes.clock
                s1 = 8
                s0 = narrow32(s0 &+ s1)
                s1 = 599
                if s0 <= s1 { pc = 409; continue }
                s0 = 0
                return s0
            case 409:
                s0 = l1
                s1 = 3
                try object(s0)[crew: .action] = s1
                s0 = l1
                s1 = 8
                s2 = 1
                try applyCrewTool(s0, s1, s2)
                pc = 1012; continue
            case 424:
                s0 = 0
                l4 = s0
                pc = 427; continue
            case 427:
                s0 = l4
                s1 = 3
                if s0 >= s1 { pc = 895; continue }
                s0 = l1
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l4
                s0 = try element(s0, s1)
                s1 = 116
                if s0 == s1 { pc = 450; continue }
                s0 = l2
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow8(s0)
                l2 = s0
                pc = 450; continue
            case 450:
                s0 = l2
                if s0 >= 0 { pc = 885; continue }
                s0 = l1
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l4
                s0 = try element(s0, s1)
                s0 = try toolIndex(s0)
                l5 = s0
                s0 = l1
                s1 = l5
                s0 = try toolActionForObject(s0, s1)
                l6 = s0
                s0 = l1
                s1 = l4
                try object(s0).fields[269] = s1
                s0 = l6
                switch s0 {
                case -2: pc = 860
                case -1: pc = 838
                case 0, 1, 2, 3: pc = 882
                case 4: pc = 528
                case 5: pc = 626
                default: pc = 882
                }
                continue
            case 528:
                s0 = mission.routes.clock
                s1 = globals[253]
                s2 = l1
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .kind] ?? 0
                s1 = try element(s1, s2)
                s2 = l5
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 599
                if s0 <= s1 { pc = 554; continue }
                s0 = 0
                return s0
            case 554:
                s0 = l1
                s1 = l6
                try object(s0)[crew: .action] = s1
                s0 = l1
                s1 = globals[253]
                s2 = l1
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .kind] ?? 0
                s1 = try element(s1, s2)
                s2 = l5
                s1 = try element(s1, s2)
                s2 = 1
                try applyCrewTool(s0, s1, s2)
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 882; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 120
                if s0 != s1 { pc = 882; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = globals[253]
                s3 = l1
                s3 = try object(s3)[crew: .actionTarget] ?? 0
                s3 = try object(s3)[map: .kind] ?? 0
                s2 = try element(s2, s3)
                s3 = l5
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                pc = 895; continue
            case 626:
                s0 = mission.routes.clock
                s1 = globals[253]
                s2 = l1
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .kind] ?? 0
                s1 = try element(s1, s2)
                s2 = l5
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 599
                if s0 <= s1 { pc = 652; continue }
                s0 = 0
                return s0
            case 652:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 810; continue }
                s0 = mission.map.changedObjects
                s1 = l1
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l1
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 810; continue }
                s0 = mission.map.changedObjects
                s1 = l1
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l1
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l7 = s1
                if s0 == 0 { pc = 810; continue }
                s0 = l7
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = 60
                s0 = narrow32(s0 / (try divisor(s1)))
                l8 = s0
                s0 = l7
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = l8
                s2 = 60
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = 10
                s0 = narrow32(s0 / (try divisor(s1)))
                l9 = s0
                s0 = l7
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = l8
                s2 = 60
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = l9
                s2 = 10
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                l10 = s0
                s0 = 0
                s1 = 0
                s2 = 172
                s3 = 3
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = make("Integer")
                s7 = s6
                s8 = l8
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 1
                s6 = make("Integer")
                s7 = s6
                s8 = l9
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = s3
                s5 = 2
                s6 = make("Integer")
                s7 = s6
                s8 = l10
                try object(s7).number = s8
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 810:
                s0 = l1
                s1 = l6
                try object(s0)[crew: .action] = s1
                s0 = l1
                s1 = globals[253]
                s2 = l1
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .kind] ?? 0
                s1 = try element(s1, s2)
                s2 = l5
                s1 = try element(s1, s2)
                s2 = 1
                try applyCrewTool(s0, s1, s2)
                pc = 895; continue
            case 838:
                s0 = 0
                s1 = 0
                s2 = 166
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 860:
                s0 = 0
                s1 = 0
                s2 = 168
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 882:
                pc = 1012; continue
            case 885:
                s0 = l4
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l4 = s0
                pc = 427; continue
            case 895:
                pc = 1012; continue
            case 898:
                s0 = 0
                s1 = 0
                s2 = 169
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 920:
                s0 = l0
                s1 = 126
                s1 = string(String(s1))
                s0 = equal(s0, s1) ? 1 : 0
                if s0 == 0 { pc = 1012; continue }
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 948; continue }
                s0 = try trainingProgressStep()
                globals[69] = s0
                pc = 952; continue
            case 948:
                s0 = 1
                globals[69] = s0
                pc = 952; continue
            case 952:
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l3 = s0
                pc = 961; continue
            case 961:
                s0 = l3
                if s0 < 0 { pc = 1000; continue }
                s0 = mission.crew.members
                s1 = l3
                s0 = try element(s0, s1)
                s1 = s0
                l4 = s1
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l4
                s1 = 0
                try object(s0).fields[259] = s1
                s0 = l4
                s1 = 0
                try object(s0)[crew: .action] = s1
                l3 = narrow32(l3 &+ (-1))
                pc = 961; continue
            case 1000:
                s0 = 1
                globals[78] = s0
                s0 = 0
                globals[79] = s0
                s0 = 1
                globals[80] = s0
                pc = 1012; continue
            case 1012:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func trainingProgressStep() throws -> Int {
        var l0 = 0
        var l1 = 0
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 5
                l0 = s0
                s0 = globals[145]
                switch s0 {
                case 1: pc = 44
                case 2: pc = 71
                case 3: pc = 98
                case 4: pc = 126
                case 5: pc = 154
                case 6: pc = 257
                default: pc = 282
                }
                continue
            case 44:
                s0 = mission.map.objects
                s1 = 4
                s2 = 4
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = 4
                l0 = s0
                pc = 282; continue
            case 71:
                s0 = mission.map.objects
                s1 = 3
                s2 = 5
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = 4
                l0 = s0
                pc = 282; continue
            case 98:
                s0 = mission.map.objects
                s1 = 3
                s2 = 11
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = 4
                l0 = s0
                pc = 282; continue
            case 126:
                s0 = mission.map.objects
                s1 = 5
                s2 = 6
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = 4
                l0 = s0
                pc = 282; continue
            case 154:
                s0 = mission.map.changedObjects
                s1 = 4
                s2 = 5
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                l1 = s0
                s0 = mission.map.changedObjects
                s1 = 8
                s2 = 5
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                l2 = s0
                s0 = l1
                if s0 == 0 { pc = 282; continue }
                s0 = l2
                if s0 == 0 { pc = 282; continue }
                s0 = l1
                s0 = try object(s0)[map: .value] ?? 0
                s1 = 113
                if s0 != s1 { pc = 282; continue }
                s0 = l2
                s0 = try object(s0)[map: .value] ?? 0
                s1 = 114
                if s0 != s1 { pc = 282; continue }
                s0 = l1
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = l2
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = mission.map.objects
                s1 = 9
                s2 = 5
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = 4
                l0 = s0
                pc = 282; continue
            case 257:
                s0 = mission.map.objects
                s1 = 3
                s2 = 6
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 282; continue }
                s0 = 4
                l0 = s0
                pc = 282; continue
            case 282:
                s0 = l0
                return s0
            default: throw Fault.game
            }
        }
    }

    func showMissionActionMenu() throws {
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
                s0 = mission.phaseCode
                if s0 != 0 { pc = 23; continue }
                s0 = 2
                s0 = try array(s0, "array")
                s1 = s0
                l0 = s1
                s1 = 0
                s2 = 120
                try store(s0, s1, narrow16(s2))
                s0 = l0
                s1 = 1
                s2 = 121
                try store(s0, s1, narrow16(s2))
                pc = 86; continue
            case 23:
                s0 = mission.crew.selectedMember
                s0 = try object(s0).fields[261] ?? 0
                if s0 <= 0 { pc = 33; continue }
                return
            case 33:
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 != 0 { pc = 77; continue }
                s0 = mission.crew.selectedMember
                s0 = try crewEquipmentWeight(s0)
                if s0 <= 0 { pc = 77; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0).fields[260] ?? 0
                if s0 != 0 { pc = 77; continue }
                s0 = 2
                s0 = try array(s0, "array")
                s1 = s0
                l0 = s1
                s1 = 0
                s2 = 117
                try store(s0, s1, narrow16(s2))
                s0 = l0
                s1 = 1
                s2 = 118
                try store(s0, s1, narrow16(s2))
                pc = 86; continue
            case 77:
                s0 = 1
                s0 = try array(s0, "array")
                s1 = s0
                l0 = s1
                s1 = 0
                s2 = 117
                try store(s0, s1, narrow16(s2))
                pc = 86; continue
            case 86:
                s0 = 2
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = try crewAtSelectedIndex()
                s4 = try object(s4)[crew: .id] ?? 0
                try store(s2, s3, narrow8(s4))
                s2 = l0
                s3 = try localizedGlyphs(.action)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func showTutorialHint(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int) throws -> Int {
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[170]
                s1 = l0
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 15; continue }
                s0 = globals[108]
                s1 = -1
                if s0 <= s1 { pc = 21; continue }
                pc = 15; continue
            case 15:
                s0 = l3
                if s0 != 0 { pc = 21; continue }
                s0 = 0
                return s0
            case 21:
                s0 = globals[170]
                s1 = l0
                s2 = 1
                try store(s0, s1, narrow8(s2))
                s0 = globals[97]
                s1 = 3
                if s0 != s1 { pc = 42; continue }
                s0 = globals[107]
                s1 = 3
                s2 = -1
                try playSound(s0, s1, s2)
                pc = 42; continue
            case 42:
                s0 = 42
                s1 = l1
                s2 = -1
                if s1 != s2 { pc = 53; continue }
                s1 = 0
                pc = 64; continue
            case 53:
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = l1
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = l2
                try store(s2, s3, narrow8(s4))
                pc = 64; continue
            case 64:
                s2 = 2
                s3 = l0
                s2 = narrow32(s2 &+ s3)
                s3 = 3
                s2 = narrow32(s2 &- s3)
                s2 = narrow16(s2)
                s3 = 0
                s4 = values([126], "array")
                s5 = MessageID.helpPrompt.rawValue
                try showMessage(s0, s1, s2, s3, s4, s5)
                saveOptions()
                s0 = 1
                return s0
            default: throw Fault.game
            }
        }
    }

    func returnFromMission(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 2
                try loadSceneSprites(s0)
                s0 = l0
                s0 = 3
                globals[97] = s0
                s0 = 1
                globals[109] = s0
                s0 = globals[107]
                s0 = try selectedSoundIndex(in: s0)
                if s0 == 0 { pc = 48; continue }
                s0 = globals[151]
                s1 = 9
                if s0 == s1 { pc = 48; continue }
                s0 = globals[151]
                s1 = 2
                if s0 == s1 { pc = 48; continue }
                s0 = globals[107]
                s1 = 0
                s2 = -1
                try playSound(s0, s1, s2)
                pc = 48; continue
            case 48:
                return
            default: throw Fault.game
            }
        }
    }

    func applySceneTransition() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[169]
                if s0 != 0 { pc = 7; continue }
                return
            case 7:
                s0 = 0
                globals[169] = s0
                s0 = 1
                globals[184] = s0
                s0 = globals[168]
                switch s0 {
                case 1: pc = 100
                case 2: pc = 48
                case 3: pc = 172
                case 4: pc = 212
                default: pc = 227
                }
                continue
            case 48:
                s0 = 0
                globals[168] = s0
                s0 = 4
                s0 = try array(s0, "array")
                s1 = s0
                s2 = 0
                s3 = 1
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
                try enterPlanning()
                s0 = globals[294]
                globals[290] = s0
                s0 = globals[295]
                globals[291] = s0
                s0 = globals[305]
                globals[303] = s0
                s0 = globals[287]
                globals[289] = s0
                pc = 227; continue
            case 100:
                s0 = 0
                globals[168] = s0
                s0 = 5
                s0 = try array(s0, "array")
                s1 = s0
                s2 = 0
                s3 = 2
                try store(s1, s2, s3)
                s1 = s0
                s2 = 1
                s3 = 4
                try store(s1, s2, s3)
                s1 = s0
                s2 = 2
                s3 = 5
                try store(s1, s2, s3)
                s1 = s0
                s2 = 3
                s3 = 3
                try store(s1, s2, s3)
                s1 = 4
                s2 = 6
                try store(s0, s1, s2)
                s0 = 10
                try waitForSplash(s0)
                s0 = 10
                try waitForSplash(s0)
                try startLiveMission()
                s0 = globals[296]
                globals[290] = s0
                s0 = globals[297]
                globals[291] = s0
                s0 = globals[306]
                globals[303] = s0
                s0 = globals[288]
                globals[289] = s0
                pc = 227; continue
            case 172:
                s0 = 0
                globals[168] = s0
                s0 = globals[174]
                try returnFromMission(s0)
                s0 = globals[107]
                s0 = try selectedSoundIndex(in: s0)
                if s0 == 0 { pc = 227; continue }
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
                pc = 227; continue
            case 212:
                s0 = 0
                globals[168] = s0
                try keepHighScoresLocal()
                s0 = -1
                globals[130] = s0
                try openHighScores()
                pc = 227; continue
            case 227:
                s0 = 0
                globals[184] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func restoreMissionSetup() throws {
        var l0 = 0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[150]
                globals[149] = s0
                s0 = mission.savedTime
                mission.remainingTime = s0
                s0 = mission.map.savedLinks
                s1 = mission.map.links
                try copyMapLookup(s0, s1)
                s0 = mission.map.savedChanges
                s1 = mission.map.changedObjects
                try copyMapObjects(s0, s1)
                s0 = mission.crew.members
                try clearCollection(s0)
                s0 = mission.crew.savedMembers
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 43; continue
            case 43:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 80; continue }
                s0 = l0
                s0 = try nextItem(s0)
                s1 = s0
                l1 = s1
                try clearCrewLoot(s0)
                s0 = l1
                try updateCrewEquipmentWeight(s0)
                s0 = mission.crew.members
                s1 = l1
                try appendItem(s0, s1)
                pc = 43; continue
            case 80:
                s0 = globals[143]
                try clearCollection(s0)
                s0 = globals[144]
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 93; continue
            case 93:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 117; continue }
                s0 = globals[143]
                s1 = l0
                s1 = try nextItem(s1)
                try appendItem(s0, s1)
                pc = 93; continue
            case 117:
                s0 = 0
                l0 = s0
                pc = 119; continue
            case 119:
                s0 = l0
                s1 = 3
                if s0 >= s1 { pc = 145; continue }
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l0
                s2 = globals[60]
                s3 = l0
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                l0 = narrow32(l0 &+ (1))
                pc = 119; continue
            case 145:
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                try clearCrewLoot(s0)
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                try resetCrewPosition(s0)
                s0 = globals[145]
                try prepareMission(s0)
                saveRemainingAttempts()
                return
            default: throw Fault.game
            }
        }
    }

    func showMissionRetryMenu() throws {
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
                s0 = globals[163]
                if s0 <= 0 { pc = 32; continue }
                s0 = globals[108]
                s1 = -1
                if s0 == s1 { pc = 32; continue }
                s0 = values([192, 191], "array")
                l0 = s0
                pc = 42; continue
            case 32:
                s0 = values([192], "array")
                l0 = s0
                pc = 42; continue
            case 42:
                s0 = 14
                s1 = 0
                s2 = l0
                s3 = try localizedGlyphs(.loading)
                s4 = 1
                try showMenu(s0, s1, s2, s3, s4)
                return
            default: throw Fault.game
            }
        }
    }

    func advanceCampaign() throws {
        var l0 = 0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[108]
                s1 = 2
                if s0 >= s1 { pc = 11; continue }
                s0 = 3
                globals[163] = s0
                pc = 11; continue
            case 11:
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                if s0 <= 0 { pc = 69; continue }
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 27; continue
            case 27:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 63; continue }
                s0 = l0
                s0 = try nextItem(s0)
                s1 = s0
                l1 = s1
                s1 = 0
                try clearCrewEquipment(s0, s1)
                s0 = l1
                try clearCrewLoot(s0)
                s0 = l1
                s1 = 0
                try object(s0)[crew: .carriedWeight] = s1
                pc = 27; continue
            case 63:
                s0 = mission.crew.members
                try clearCollection(s0)
                pc = 69; continue
            case 69:
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 0
                try clearCrewEquipment(s0, s1)
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                try clearCrewLoot(s0)
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 0
                try object(s0)[crew: .carriedWeight] = s1
                s0 = globals[149]
                globals[150] = s0
                s0 = globals[145]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                try prepareMission(s0)
                saveProgress()
                deleteMissionSave()
                return
            default: throw Fault.game
            }
        }
    }

    func prepareMission(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 3
                globals[168] = s0
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 24; continue }
                s0 = l0
                s1 = 6
                if s0 <= s1 { pc = 24; continue }
                s0 = 165
                globals[151] = s0
                return
            case 24:
                s0 = l0
                s1 = 26
                if s0 <= s1 { pc = 37; continue }
                s0 = 164
                globals[151] = s0
                return
            case 37:
                s0 = globals[145]
                s1 = l0
                if s0 == s1 { pc = 177; continue }
                s0 = l0
                globals[145] = s0
                s0 = globals[145]
                try loadMissionMap(s0)
                s0 = globals[145]
                s1 = 1
                if s0 == s1 { pc = 69; continue }
                s0 = globals[145]
                s1 = 7
                if s0 != s1 { pc = 81; continue }
                pc = 69; continue
            case 69:
                s0 = mission.crew.members
                try clearCollection(s0)
                s0 = globals[143]
                try clearCollection(s0)
                pc = 81; continue
            case 81:
                s0 = 0
                l1 = s0
                pc = 83; continue
            case 83:
                s0 = l1
                s1 = globals[142]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 131; continue }
                s0 = globals[142]
                s1 = l1
                s0 = try element(s0, s1)
                try resetCrewRoute(s0)
                s0 = globals[142]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                try clearCrewEquipment(s0, s1)
                s0 = globals[142]
                s1 = l1
                s0 = try element(s0, s1)
                try clearCrewLoot(s0)
                s0 = globals[142]
                s1 = l1
                s0 = try element(s0, s1)
                s1 = 0
                try object(s0)[crew: .carriedWeight] = s1
                l1 = narrow32(l1 &+ (1))
                pc = 83; continue
            case 131:
                s0 = globals[145]
                s1 = 1
                if s0 != s1 { pc = 172; continue }
                s0 = 2
                globals[151] = s0
                s0 = 2
                l1 = s0
                pc = 144; continue
            case 144:
                s0 = l1
                s1 = globals[170]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 166; continue }
                s0 = globals[170]
                s1 = l1
                s2 = 0
                try store(s0, s1, narrow8(s2))
                s0 = l1
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l1 = s0
                pc = 144; continue
            case 166:
                saveOptions()
                pc = 177; continue
            case 172:
                s0 = 9
                globals[151] = s0
                pc = 177; continue
            case 177:
                s0 = 0
                globals[69] = s0
                return
            default: throw Fault.game
            }
        }
    }
}
