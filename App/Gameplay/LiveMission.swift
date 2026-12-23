import Foundation

extension Game {
    func startLiveMission() throws {
        var l0 = 0
        var l1 = 0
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
                s0 = globals[145]
                s1 = 6
                if s0 > s1 { pc = 38; continue }
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                if s0 != 0 { pc = 38; continue }
                s0 = 0
                s1 = 0
                s2 = 167
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 38:
                s0 = globals[107]
                s1 = 3
                s2 = -1
                try playSound(s0, s1, s2)
                s0 = 0
                globals[27] = s0
                s0 = 10
                try waitForSplash(s0)
                s0 = 0
                globals[28] = s0
                s0 = 0
                try loadSceneSprites(s0)
                try loadMapTileVariants()
                s0 = 50
                try waitForSplash(s0)
                s0 = 1
                globals[97] = s0
                s0 = globals[16]
                s1 = globals[17]
                s0 = try surface(s0, s1)
                globals[27] = s0
                s0 = globals[27]
                s0 = try graphics(for: s0)
                globals[28] = s0
                s0 = 10
                try waitForSplash(s0)
                s0 = 0
                globals[157] = s0
                s0 = 0
                globals[62] = s0
                s0 = 0
                globals[63] = s0
                s0 = 0
                globals[64] = s0
                s0 = 0
                globals[65] = s0
                s0 = 1
                mission.phaseCode = s0
                s0 = 0
                globals[94] = s0
                s0 = globals[149]
                globals[150] = s0
                s0 = mission.remainingTime
                mission.savedTime = s0
                s0 = 0
                globals[114] = s0
                s0 = mission.crew.savedMembers
                try clearCollection(s0)
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 167; continue
            case 167:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 200; continue }
                s0 = l0
                s0 = try nextItem(s0)
                s1 = s0
                l1 = s1
                try resetCrewPosition(s0)
                s0 = mission.crew.savedMembers
                s1 = l1
                try appendItem(s0, s1)
                pc = 167; continue
            case 200:
                s0 = 0
                l0 = s0
                pc = 202; continue
            case 202:
                s0 = l0
                s1 = 3
                if s0 >= s1 { pc = 228; continue }
                s0 = globals[60]
                s1 = l0
                s2 = globals[142]
                s3 = 0
                s2 = try element(s2, s3)
                s2 = try object(s2)[crew: .equipment] ?? 0
                s3 = l0
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                l0 = narrow32(l0 &+ (1))
                pc = 202; continue
            case 228:
                s0 = globals[144]
                try clearCollection(s0)
                s0 = globals[143]
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 241; continue
            case 241:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 265; continue }
                s0 = globals[144]
                s1 = l0
                s1 = try nextItem(s1)
                try appendItem(s0, s1)
                pc = 241; continue
            case 265:
                s0 = mission.map.links
                s1 = mission.map.savedLinks
                try copyMapLookup(s0, s1)
                s0 = mission.map.changedObjects
                s1 = mission.map.savedChanges
                try copyMapObjects(s0, s1)
                s0 = mission.map.changedObjects
                try clearCollection(s0)
                s0 = 0
                try resetMissionObjects(s0)
                s0 = globals[108]
                s1 = -1
                if s0 > s1 { pc = 308; continue }
                s0 = globals[145]
                s1 = 6
                if s0 != s1 { pc = 327; continue }
                pc = 308; continue
            case 308:
                s0 = mission.crew.members
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                try appendItem(s0, s1)
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                try resetCrewRoute(s0)
                pc = 327; continue
            case 327:
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow8(s0)
                mission.crew.selectedIndex = s0
                s0 = try crewAtSelectedIndex()
                mission.crew.selectedMember = s0
                s0 = 0
                mission.routes.clock = s0
                s0 = 0
                globals[94] = s0
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 1
                s3 = 0
                s4 = 0
                try positionMapViewport(s0, s1, s2, s3, s4)
                try layoutMapControls()
                s0 = 4
                globals[78] = s0
                s0 = 5
                globals[80] = s0
                s0 = 0
                globals[32] = s0
                s0 = globals[16]
                globals[72] = s0
                s0 = 0
                l0 = s0
                pc = 394; continue
            case 394:
                s0 = l0
                s1 = mission.routes.stepIndices
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 414; continue }
                s0 = mission.routes.stepIndices
                s1 = l0
                s2 = 0
                try store(s0, s1, s2)
                l0 = narrow32(l0 &+ (1))
                pc = 394; continue
            case 414:
                try invalidateMissionMap()
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func checkCrewAlarmZone(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var l5 = 0
        var l6 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try updateCrewDestination(s0)
                if s0 != 0 { pc = 9; continue }
                s0 = 0
                return s0
            case 9:
                s0 = globals[272]
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 42; continue }
                s0 = globals[271]
                s1 = mission.map.getawayColumn
                s2 = 1
                s1 = narrow32(s1 &- s2)
                if s0 == s1 { pc = 40; continue }
                s0 = globals[271]
                s1 = mission.map.getawayColumn
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                if s0 != s1 { pc = 42; continue }
                pc = 40; continue
            case 40:
                s0 = 0
                return s0
            case 42:
                s0 = mission.map.columns
                s1 = globals[271]
                s0 = try element(s0, s1)
                s1 = globals[272]
                s0 = try element(s0, s1)
                s1 = 12
                if s0 <= s1 { pc = 62; continue }
                s0 = 1
                pc = 63; continue
            case 62:
                s0 = 0
                pc = 63; continue
            case 63:
                s1 = s0
                l2 = s1
                if s0 == 0 { pc = 239; continue }
                s0 = l1
                if s0 != 0 { pc = 239; continue }
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l3 = s0
                pc = 79; continue
            case 79:
                s0 = l3
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 216; continue }
                s0 = l3
                s0 = try nextItem(s0)
                s1 = s0
                l4 = s1
                s0 = try object(s0).fields[261] ?? 0
                if s0 <= 0 { pc = 109; continue }
                pc = 79; continue
            case 109:
                s0 = l4
                s0 = try object(s0)[crew: .column] ?? 0
                l5 = s0
                s0 = l4
                s0 = try object(s0)[crew: .row] ?? 0
                l6 = s0
                s0 = l4
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 176; continue }
                s0 = l4
                s1 = l0
                if s0 == s1 { pc = 176; continue }
                s0 = l4
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = globals[33]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l4
                s2 = try object(s2)[crew: .direction] ?? 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                s0 = l4
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = globals[33]
                s2 = 1
                s1 = try element(s1, s2)
                s2 = l4
                s2 = try object(s2)[crew: .direction] ?? 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l6 = s0
                pc = 176; continue
            case 176:
                s0 = l5
                s1 = globals[271]
                if s0 != s1 { pc = 213; continue }
                s0 = l6
                s1 = globals[272]
                if s0 != s1 { pc = 213; continue }
                s0 = l5
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 208; continue }
                s0 = l6
                s1 = mission.map.getawayRow
                if s0 == s1 { pc = 213; continue }
                pc = 208; continue
            case 208:
                s0 = 0
                l2 = s0
                pc = 216; continue
            case 213:
                pc = 79; continue
            case 216:
                s0 = l2
                if s0 == 0 { pc = 239; continue }
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 239; continue }
                s0 = globals[271]
                s1 = globals[272]
                s0 = try mapCoordinateKey(s0, s1)
                try triggerMapAlarm(s0)
                pc = 239; continue
            case 239:
                s0 = l2
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func checkCrewDestination(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var l3 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try updateCrewDestination(s0)
                if s0 != 0 { pc = 9; continue }
                s0 = 0
                return s0
            case 9:
                s0 = globals[271]
                s1 = globals[272]
                s0 = try mapCoordinateKey(s0, s1)
                l2 = s0
                s0 = mission.map.objects
                s1 = l2
                s0 = try containsKey(s0, s1)
                s1 = s0
                l3 = s1
                if s0 == 0 { pc = 202; continue }
                s0 = mission.map.objects
                s1 = l2
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l4 = s1
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 20
                if s0 == s1 { pc = 62; continue }
                s0 = l4
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 25
                if s0 != s1 { pc = 64; continue }
                pc = 62; continue
            case 62:
                s0 = 0
                return s0
            case 64:
                s0 = l4
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 6
                if s0 != s1 { pc = 101; continue }
                s0 = mission.remainingFee
                if s0 > 0 { pc = 99; continue }
                s0 = l4
                s0 = try object(s0)[map: .workProgress] ?? 0
                if s0 <= 0 { pc = 101; continue }
                s0 = l4
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = mission.routes.clock
                if s0 > s1 { pc = 101; continue }
                pc = 99; continue
            case 99:
                s0 = 0
                return s0
            case 101:
                s0 = l4
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 4
                if s0 != s1 { pc = 143; continue }
                s0 = l1
                if s0 == 0 { pc = 143; continue }
                s0 = mission.requiredLoot
                s1 = 5
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 141; continue }
                s0 = l4
                s0 = try object(s0)[map: .workProgress] ?? 0
                if s0 <= 0 { pc = 143; continue }
                s0 = l4
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = mission.routes.clock
                if s0 > s1 { pc = 143; continue }
                pc = 141; continue
            case 141:
                s0 = 0
                return s0
            case 143:
                s0 = l4
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 1
                if s0 == s1 { pc = 161; continue }
                s0 = l4
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 2
                if s0 != s1 { pc = 202; continue }
                pc = 161; continue
            case 161:
                s0 = l1
                if s0 != 0 { pc = 177; continue }
                s0 = l4
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 177; continue }
                s0 = 0
                return s0
            case 177:
                s0 = l1
                if s0 == 0 { pc = 202; continue }
                s0 = l4
                s0 = try object(s0)[map: .workProgress] ?? 0
                if s0 <= 0 { pc = 202; continue }
                s0 = l4
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = mission.routes.clock
                if s0 > s1 { pc = 202; continue }
                s0 = 0
                return s0
            case 202:
                s0 = l3
                return s0
            default: throw Fault.game
            }
        }
    }

    func triggerMapAlarm(_ a0: Int) throws {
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
                s0 = mission.map.links
                s1 = l0
                s0 = try containsKey(s0, s1)
                if s0 != 0 { pc = 11; continue }
                return
            case 11:
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 44; continue }
                s0 = 5
                globals[69] = s0
                s0 = 39
                s1 = 0
                s2 = 156
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 44:
                s0 = globals[62]
                if s0 != 0 { pc = 94; continue }
                s0 = mission.remainingTime
                s1 = mission.routes.clock
                s2 = 20
                s3 = 30
                s2 = try randomInRange(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s0 = min(s0, s1)
                mission.remainingTime = s0
                s0 = 1
                globals[62] = s0
                s0 = 0
                s1 = 0
                s2 = 146
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 94; continue
            case 94:
                return
            default: throw Fault.game
            }
        }
    }

    func adjustMissionTimeForAlarm(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[62]
                if s0 == 0 { pc = 7; continue }
                return
            case 7:
                s0 = l0
                if s0 == 0 { pc = 58; continue }
                s0 = globals[64]
                if s0 != 0 { pc = 88; continue }
                s0 = globals[63]
                if s0 == 0 { pc = 39; continue }
                s0 = mission.remainingTime
                s1 = 0
                s2 = 30
                s1 = try randomInRange(s1, s2)
                s0 = narrow32(s0 &- s1)
                mission.remainingTime = s0
                pc = 53; continue
            case 39:
                s0 = mission.remainingTime
                s1 = 30
                s2 = 50
                s1 = try randomInRange(s1, s2)
                s0 = narrow32(s0 &- s1)
                mission.remainingTime = s0
                pc = 53; continue
            case 53:
                s0 = 1
                globals[64] = s0
                return
            case 58:
                s0 = globals[63]
                if s0 != 0 { pc = 88; continue }
                s0 = globals[64]
                if s0 != 0 { pc = 88; continue }
                s0 = mission.remainingTime
                s1 = 10
                s2 = 30
                s1 = try randomInRange(s1, s2)
                s0 = narrow32(s0 &- s1)
                mission.remainingTime = s0
                s0 = 1
                globals[63] = s0
                pc = 88; continue
            case 88:
                return
            default: throw Fault.game
            }
        }
    }

    func updateMission() throws {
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
                s0 = globals[26]
                s1 = -1
                if s0 == s1 { pc = 130; continue }
                s0 = globals[26]
                l0 = s0
                s0 = -1
                globals[26] = s0
                s0 = l0
                switch s0 {
                case 185: pc = 44
                case 186: pc = 87
                default: pc = 130
                }
                continue
            case 44:
                s0 = 0
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = mission.crew.selectedMember
                s4 = try object(s4)[crew: .id] ?? 0
                try store(s2, s3, narrow8(s4))
                s2 = 185
                s3 = 0
                s4 = values([126], "array")
                s5 = 41
                s6 = mission.crew.selectedMember
                s6 = try object(s6)[crew: .id] ?? 0
                s5 = narrow32(s5 &+ s6)
                s5 = narrow16(s5)
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 87:
                s0 = 0
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = mission.crew.selectedMember
                s4 = try object(s4)[crew: .id] ?? 0
                try store(s2, s3, narrow8(s4))
                s2 = 186
                s3 = 0
                s4 = values([126], "array")
                s5 = 41
                s6 = mission.crew.selectedMember
                s6 = try object(s6)[crew: .id] ?? 0
                s5 = narrow32(s5 &+ s6)
                s5 = narrow16(s5)
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 130:
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 137; continue }
                return
            case 137:
                s0 = mission.crew.selectedIndex
                s1 = -1
                if s0 != s1 { pc = 152; continue }
                s0 = 0
                mission.crew.selectedMember = s0
                try invalidateMissionMap()
                return
            case 152:
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 345; continue }
                s0 = globals[90]
                if s0 != 0 { pc = 345; continue }
                s0 = globals[80]
                s1 = 5
                if s0 == s1 { pc = 345; continue }
                s0 = mission.routes.clock
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow16(s0)
                mission.routes.clock = s0
                s0 = mission.routes.clock
                s1 = mission.remainingTime
                s2 = 10
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 222; continue }
                s0 = globals[108]
                s1 = -1
                if s0 <= s1 { pc = 222; continue }
                s0 = globals[65]
                if s0 != 0 { pc = 222; continue }
                s0 = globals[107]
                s1 = 6
                s2 = -1
                try playSound(s0, s1, s2)
                s0 = 1
                globals[65] = s0
                pc = 345; continue
            case 222:
                s0 = mission.routes.clock
                s1 = mission.remainingTime
                s2 = 1
                s1 = narrow32(s1 &- s2)
                if s0 != s1 { pc = 291; continue }
                s0 = globals[108]
                s1 = -1
                if s0 <= s1 { pc = 291; continue }
                s0 = mission.map.getawayColumn
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                s1 = try object(s1)[crew: .column] ?? 0
                if s0 != s1 { pc = 345; continue }
                s0 = mission.map.getawayRow
                s1 = globals[142]
                s2 = 0
                s1 = try element(s1, s2)
                s1 = try object(s1)[crew: .row] ?? 0
                if s0 != s1 { pc = 345; continue }
                s0 = globals[142]
                s1 = 0
                s0 = try element(s0, s1)
                s0 = try object(s0).fields[260] ?? 0
                if s0 != 0 { pc = 345; continue }
                s0 = globals[80]
                if s0 != 0 { pc = 345; continue }
                try updateCrewOnMap()
                pc = 345; continue
            case 291:
                s0 = mission.routes.clock
                s1 = mission.remainingTime
                if s0 <= s1 { pc = 345; continue }
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 317; continue }
                s0 = 5
                globals[69] = s0
                try prepareCrewForMap()
                pc = 345; continue
            case 317:
                s0 = globals[80]
                if s0 != 0 { pc = 345; continue }
                s0 = 2
                globals[69] = s0
                s0 = 4
                globals[78] = s0
                s0 = 0
                globals[79] = s0
                try centerMapOnCrewStart()
                try layoutMapControls()
                s0 = 4
                globals[80] = s0
                pc = 345; continue
            case 345:
                s0 = mission.crew.members
                s0 = try itemIterator(s0)
                l0 = s0
                pc = 352; continue
            case 352:
                s0 = l0
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 1599; continue }
                s0 = globals[80]
                s1 = 5
                if s0 != s1 { pc = 371; continue }
                pc = 1599; continue
            case 371:
                s0 = l0
                s0 = try nextItem(s0)
                l1 = s0
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = l1
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 != s1 { pc = 414; continue }
                s0 = globals[80]
                if s0 != 0 { pc = 414; continue }
                s0 = l1
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = l1
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 0
                s3 = 0
                s4 = 0
                try positionMapViewport(s0, s1, s2, s3, s4)
                pc = 414; continue
            case 414:
                s0 = l1
                s0 = try object(s0).fields[261] ?? 0
                if s0 <= 0 { pc = 460; continue }
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[259] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0).fields[259] = s1
                s0 = l1
                s0 = try object(s0).fields[259] ?? 0
                s1 = 12
                if s0 < s1 { pc = 352; continue }
                s0 = l1
                s1 = 0
                try object(s0).fields[259] = s1
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[261] ?? 0
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s1 = narrow16(s1)
                try object(s0).fields[261] = s1
                pc = 352; continue
            case 460:
                s0 = l1
                s0 = try object(s0).fields[260] ?? 0
                if s0 == 0 { pc = 1099; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = l1
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 != s1 { pc = 495; continue }
                s0 = globals[126]
                s1 = 999999
                if s0 != s1 { pc = 495; continue }
                s0 = 999999
                globals[127] = s0
                pc = 495; continue
            case 495:
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[259] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0).fields[259] = s1
                s0 = l1
                try markCrewRouteTile(s0)
                s0 = l1
                s0 = try object(s0).fields[259] ?? 0
                s1 = 12
                if s0 < s1 { pc = 1099; continue }
                s0 = l1
                s1 = 0
                try object(s0).fields[259] = s1
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 600; continue }
                s0 = l1
                s1 = s0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = globals[33]
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l1
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .column] = s1
                s0 = l1
                s1 = s0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = globals[33]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l1
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .row] = s1
                s0 = l1
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l1
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 600; continue }
                s0 = l1
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 600; continue }
                try promptForGetaway()
                pc = 600; continue
            case 600:
                s0 = mission.phaseCode
                if s0 == 0 { pc = 614; continue }
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 2
                if s0 != s1 { pc = 619; continue }
                pc = 614; continue
            case 614:
                s0 = l1
                s1 = 0
                try object(s0).fields[260] = s1
                pc = 619; continue
            case 619:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 1099; continue }
                s0 = mission.phaseCode
                if s0 != 0 { pc = 645; continue }
                s0 = l1
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l1
                s1 = 0
                try object(s0)[crew: .actionTarget] = s1
                pc = 1099; continue
            case 645:
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 1099; continue }
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                switch s0 {
                case 3: pc = 1018
                case 4: pc = 684
                case 5: pc = 963
                default: pc = 1099
                }
                continue
            case 684:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 938; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s2 = narrow8(s2)
                try store(s0, s1, narrow8(s2))
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 1099; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 6
                if s0 != s1 { pc = 809; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .column] ?? 0
                s1 = l1
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .row] ?? 0
                s0 = try mapCoordinateKey(s0, s1)
                l2 = s0
                s0 = mission.map.links
                s0 = try keyIterator(s0)
                l3 = s0
                pc = 759; continue
            case 759:
                s0 = l3
                s0 = try hasNextItem(s0)
                if s0 == 0 { pc = 806; continue }
                s0 = l3
                s0 = try nextItem(s0)
                l4 = s0
                s0 = l2
                s1 = mission.map.links
                s2 = l4
                s1 = try mappedValue(s1, for: s2)
                s0 = equal(s0, s1) ? 1 : 0
                if s0 == 0 { pc = 803; continue }
                s0 = mission.map.links
                s1 = l4
                s0 = try removeMappedValue(s0, for: s1)
                pc = 803; continue
            case 803:
                pc = 759; continue
            case 806:
                pc = 911; continue
            case 809:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 4
                if s0 != s1 { pc = 911; continue }
                s0 = l1
                s0 = try collectMissionLoot(s0)
                if s0 == 0 { pc = 840; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s2 = 0
                try store(s0, s1, narrow8(s2))
                pc = 911; continue
            case 840:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 != 0 { pc = 873; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = 0
                try store(s0, s1, narrow8(s2))
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s2 = 0
                try store(s0, s1, narrow8(s2))
                pc = 911; continue
            case 873:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = globals[253]
                s3 = 4
                s2 = try element(s2, s3)
                s3 = l1
                s3 = try object(s3)[crew: .equipment] ?? 0
                s4 = l1
                s4 = try object(s4).fields[269] ?? 0
                s3 = try element(s3, s4)
                s3 = try toolIndex(s3)
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s2 = 8
                try store(s0, s1, narrow8(s2))
                pc = 911; continue
            case 911:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .column] ?? 0
                s1 = l1
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .row] ?? 0
                s0 = try mapCoordinateKey(s0, s1)
                try triggerMapAlarm(s0)
                s0 = 1
                globals[29] = s0
                pc = 1077; continue
            case 938:
                s0 = l1
                s1 = l1
                s1 = try object(s1)[crew: .action] ?? 0
                s2 = l1
                s2 = try object(s2)[crew: .direction] ?? 0
                try skipRepeatedCrewActions(s0, s1, s2)
                s0 = l1
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l1
                s1 = 0
                try object(s0)[crew: .actionTarget] = s1
                pc = 1099; continue
            case 963:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 1099; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s2 = narrow8(s2)
                try store(s0, s1, narrow8(s2))
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 1099; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s2 = 5
                try store(s0, s1, narrow8(s2))
                s0 = 1
                globals[29] = s0
                pc = 1077; continue
            case 1018:
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 1077; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 1077; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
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
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 1099; continue }
                s0 = l1
                s0 = try collectMissionLoot(s0)
                s0 = 1
                globals[29] = s0
                pc = 1077; continue
            case 1077:
                s0 = l1
                s1 = l1
                s1 = try object(s1)[crew: .action] ?? 0
                s2 = l1
                s2 = try object(s2)[crew: .direction] ?? 0
                try skipRepeatedCrewActions(s0, s1, s2)
                s0 = l1
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l1
                s1 = 0
                try object(s0)[crew: .actionTarget] = s1
                pc = 1099; continue
            case 1099:
                s0 = l1
                s0 = try object(s0).fields[260] ?? 0
                if s0 != 0 { pc = 1596; continue }
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 1552; continue }
                s0 = l1
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 != 0 { pc = 1169; continue }
                s0 = globals[80]
                s1 = 2
                if s0 == s1 { pc = 1134; continue }
                s0 = globals[80]
                s1 = 3
                if s0 != s1 { pc = 1142; continue }
                pc = 1134; continue
            case 1134:
                s0 = l1
                s1 = 0
                try restoreCrewRoutePosition(s0, s1)
                pc = 1174; continue
            case 1142:
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = l1
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 != s1 { pc = 1174; continue }
                s0 = globals[80]
                if s0 != 0 { pc = 1174; continue }
                s0 = l1
                s0 = try updateCrewAction(s0)
                pc = 1174; continue
            case 1169:
                s0 = l1
                s1 = 0
                try restoreCrewRoutePosition(s0, s1)
                pc = 1174; continue
            case 1174:
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                if s0 != 0 { pc = 1184; continue }
                pc = 352; continue
            case 1184:
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 1259; continue }
                s0 = l1
                s1 = 0
                s0 = try checkCrewDestination(s0, s1)
                if s0 != 0 { pc = 1251; continue }
                s0 = l1
                s1 = 0
                s0 = try checkCrewAlarmZone(s0, s1)
                if s0 == 0 { pc = 1251; continue }
                s0 = l1
                s1 = 1
                try object(s0)[crew: .action] = s1
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = globals[80]
                s1 = 2
                if s0 != s1 { pc = 1243; continue }
                s0 = mission.routes.stepIndices
                s1 = l1
                s1 = try object(s1)[crew: .id] ?? 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &+ s3)
                try store(s0, s1, s2)
                pc = 1243; continue
            case 1243:
                s0 = l1
                s1 = 1
                try object(s0).fields[260] = s1
                pc = 352; continue
            case 1251:
                s0 = l1
                s1 = 2
                try object(s0)[crew: .action] = s1
                pc = 352; continue
            case 1259:
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 2
                if s0 != s1 { pc = 1293; continue }
                s0 = l1
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 == 0 { pc = 1596; continue }
                s0 = l1
                s1 = 1
                try object(s0).fields[260] = s1
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                pc = 352; continue
            case 1293:
                s0 = l1
                s1 = l1
                s1 = try mapObjectFacingCrew(s1)
                try object(s0)[crew: .actionTarget] = s1
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 1596; continue }
                s0 = l1
                s1 = 0
                s2 = 6
                s1 = try randomInRange(s1, s2)
                s1 = narrow8(s1)
                try object(s0).fields[259] = s1
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 5
                if s0 != s1 { pc = 1443; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .kind] ?? 0
                l2 = s0
                s0 = l1
                s1 = make("a")
                s2 = s1
                s3 = 9
                s4 = l1
                s4 = try object(s4)[crew: .column] ?? 0
                s5 = l1
                s5 = try object(s5)[crew: .row] ?? 0
                s6 = l1
                s6 = try object(s6)[crew: .direction] ?? 0
                s7 = 0
                s8 = l1
                s8 = try object(s8)[crew: .equipment] ?? 0
                s9 = l1
                s9 = try object(s9).fields[269] ?? 0
                s8 = try element(s8, s9)
                s9 = 0
                try initializeMapObject(s2, s3, s4, s5, s6, s7, s8, s9)
                try object(s0)[crew: .actionTarget] = s1
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = globals[253]
                s3 = l2
                s2 = try element(s2, s3)
                s3 = l1
                s3 = try object(s3)[crew: .equipment] ?? 0
                s4 = l1
                s4 = try object(s4).fields[269] ?? 0
                s3 = try element(s3, s4)
                s3 = try toolIndex(s3)
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                s0 = mission.map.changedObjects
                s1 = l1
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l1
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s2 = l1
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s0 = try setMappedValue(s0, s2, for: s1)
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = l1
                s1 = 1
                try object(s0).fields[260] = s1
                s0 = 1
                globals[29] = s0
                pc = 352; continue
            case 1443:
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 4
                if s0 != s1 { pc = 1517; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 120
                if s0 != s1 { pc = 1498; continue }
                s0 = l1
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = globals[253]
                s3 = l1
                s3 = try object(s3)[crew: .actionTarget] ?? 0
                s3 = try object(s3)[map: .kind] ?? 0
                s2 = try element(s2, s3)
                s3 = l1
                s3 = try object(s3)[crew: .equipment] ?? 0
                s4 = l1
                s4 = try object(s4).fields[269] ?? 0
                s3 = try element(s3, s4)
                s3 = try toolIndex(s3)
                s2 = try element(s2, s3)
                try store(s0, s1, narrow8(s2))
                pc = 1498; continue
            case 1498:
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = l1
                s1 = 1
                try object(s0).fields[260] = s1
                pc = 352; continue
            case 1517:
                s0 = l1
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 3
                if s0 != s1 { pc = 1544; continue }
                s0 = l1
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = l1
                s1 = 1
                try object(s0).fields[260] = s1
                pc = 352; continue
            case 1544:
                s0 = l1
                s1 = 2
                try object(s0)[crew: .action] = s1
                pc = 352; continue
            case 1552:
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                s1 = l1
                s1 = try object(s1)[crew: .id] ?? 0
                if s0 != s1 { pc = 1596; continue }
                s0 = l1
                s0 = try updateCrewAction(s0)
                if s0 == 0 { pc = 1596; continue }
                s0 = l1
                s1 = 1
                try object(s0).fields[260] = s1
                s0 = l1
                s1 = 1
                try applyPlannedAction(s0, s1)
                s0 = l1
                s1 = 1
                try appendCrewRouteStep(s0, s1)
                s0 = mission.routes.clock
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow16(s0)
                mission.routes.clock = s0
                pc = 1596; continue
            case 1596:
                pc = 352; continue
            case 1599:
                try updatePlannedExplosions()
                try layoutMapControls()
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 1622; continue }
                s0 = 6
                s1 = -1
                s2 = 0
                s3 = 0
                s0 = try showTutorialHint(s0, s1, s2, s3)
                return
            case 1622:
                s0 = 4
                s1 = -1
                s2 = 0
                s3 = 0
                s0 = try showTutorialHint(s0, s1, s2, s3)
                return
            default: throw Fault.game
            }
        }
    }

    func promptForGetaway() throws {
        var l0 = 0
        var l1 = 0
        var l2 = 0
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
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 158; continue }
                s0 = 1
                l0 = s0
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l1 = s0
                pc = 18; continue
            case 18:
                s0 = l1
                if s0 < 0 { pc = 96; continue }
                s0 = mission.crew.members
                s1 = l1
                s0 = try element(s0, s1)
                s1 = s0
                l2 = s1
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 88; continue }
                s0 = l2
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 88; continue }
                s0 = l2
                try updateCrewEquipmentWeight(s0)
                s0 = l2
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 != 0 { pc = 90; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 != 0 { pc = 90; continue }
                s0 = 999999
                globals[126] = s0
                s0 = 999999
                globals[127] = s0
                pc = 90; continue
            case 88:
                s0 = 0
                l0 = s0
                pc = 90; continue
            case 90:
                l1 = narrow32(l1 &+ (-1))
                pc = 18; continue
            case 96:
                s0 = l0
                if s0 == 0 { pc = 157; continue }
                s0 = globals[80]
                s1 = 2
                if s0 != s1 { pc = 125; continue }
                try centerMapOnCrewStart()
                s0 = 1
                globals[78] = s0
                s0 = 0
                globals[79] = s0
                s0 = 3
                globals[80] = s0
                pc = 200; continue
            case 125:
                s0 = globals[80]
                if s0 != 0 { pc = 157; continue }
                s0 = 17
                s1 = 0
                s2 = 173
                s3 = 0
                s4 = values([126, 127], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 157; continue
            case 157:
                return
            case 158:
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 200; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 200; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 200; continue }
                s0 = mission.crew.selectedMember
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                try object(s0).fields[263] = s1
                pc = 200; continue
            case 200:
                return
            default: throw Fault.game
            }
        }
    }

    func applyExplosionToNearbyObjects(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int) throws {
        let l0 = a0
        let l1 = a1
        var l10 = 0
        var l11 = 0
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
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
                s0 = 0
                l9 = s0
                pc = 3; continue
            case 3:
                s0 = l9
                s1 = 4
                if s0 >= s1 { pc = 263; continue }
                s0 = l0
                s1 = l6
                if s1 == 0 { pc = 26; continue }
                s1 = globals[34]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l9
                s1 = try element(s1, s2)
                pc = 34; continue
            case 26:
                s1 = globals[33]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l9
                s1 = try element(s1, s2)
                pc = 34; continue
            case 34:
                s0 = narrow32(s0 &+ s1)
                l7 = s0
                s0 = l1
                s1 = l6
                if s1 == 0 { pc = 54; continue }
                s1 = globals[34]
                s2 = 1
                s1 = try element(s1, s2)
                s2 = l9
                s1 = try element(s1, s2)
                pc = 62; continue
            case 54:
                s1 = globals[33]
                s2 = 1
                s1 = try element(s1, s2)
                s2 = l9
                s1 = try element(s1, s2)
                pc = 62; continue
            case 62:
                s0 = narrow32(s0 &+ s1)
                l8 = s0
                s0 = l7
                s1 = l8
                s0 = try mapCoordinateKey(s0, s1)
                l10 = s0
                s0 = mission.map.objects
                s1 = l10
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 257; continue }
                s0 = l2
                if s0 != 0 { pc = 99; continue }
                s0 = l10
                try triggerMapAlarm(s0)
                s0 = l5
                try adjustMissionTimeForAlarm(s0)
                pc = 99; continue
            case 99:
                s0 = mission.map.objects
                s1 = l10
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l11 = s1
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 6
                if s0 == s1 { pc = 257; continue }
                s0 = l11
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 9
                if s0 == s1 { pc = 257; continue }
                s0 = l11
                s0 = try object(s0)[map: .kind] ?? 0
                s1 = 4
                if s0 == s1 { pc = 257; continue }
                s0 = globals[252]
                s1 = l11
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try bitIsSet(s0, s1)
                if s0 != 0 { pc = 257; continue }
                s0 = l5
                if s0 != 0 { pc = 193; continue }
                s0 = mission.map.columns
                s1 = l11
                s1 = try object(s1)[map: .column] ?? 0
                s0 = try element(s0, s1)
                s1 = l11
                s1 = try object(s1)[map: .row] ?? 0
                s0 = try element(s0, s1)
                s1 = 12
                if s0 > s1 { pc = 193; continue }
                s0 = l11
                s1 = l0
                s2 = l1
                s0 = try isObjectPassable(s0, s1, s2)
                if s0 == 0 { pc = 257; continue }
                pc = 193; continue
            case 193:
                s0 = l2
                if s0 == 0 { pc = 249; continue }
                s0 = l3
                if s0 == 0 { pc = 220; continue }
                s0 = l11
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = l4
                if s0 != s1 { pc = 257; continue }
                s0 = l11
                s1 = 0
                try object(s0)[map: .workProgress] = s1
                pc = 257; continue
            case 220:
                s0 = l11
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = l4
                if s0 > s1 { pc = 238; continue }
                s0 = l11
                s0 = try object(s0)[map: .workProgress] ?? 0
                if s0 != 0 { pc = 257; continue }
                pc = 238; continue
            case 238:
                s0 = l11
                s1 = l4
                s1 = narrow16(s1)
                try object(s0)[map: .workProgress] = s1
                pc = 257; continue
            case 249:
                s0 = l11
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = 0
                try store(s0, s1, narrow8(s2))
                pc = 257; continue
            case 257:
                l9 = narrow32(l9 &+ (1))
                pc = 3; continue
            case 263:
                return
            default: throw Fault.game
            }
        }
    }

    func updateHeldMissionKey() throws {
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 7; continue }
                return
            case 7:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 23; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0).fields[260] ?? 0
                if s0 == 0 { pc = 23; continue }
                return
            case 23:
                s0 = globals[126]
                s1 = 999999
                if s0 == s1 { pc = 38; continue }
                s0 = globals[80]
                if s0 == 0 { pc = 39; continue }
                pc = 38; continue
            case 38:
                return
            case 39:
                s0 = globals[19]
                s1 = globals[126]
                s0 = actionForKey(s1)
                s1 = s0
                switch s0 {
                case 0: pc = 76
                case 1: pc = 145
                default: pc = 223
                }
                continue
            case 76:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 223; continue }
                s0 = globals[89]
                if s0 == 0 { pc = 111; continue }
                s0 = globals[89]
                s1 = 6
                if s0 == s1 { pc = 111; continue }
                s0 = globals[89]
                s1 = 3
                if s0 == s1 { pc = 111; continue }
                s0 = globals[89]
                s1 = 9
                if s0 != s1 { pc = 223; continue }
                pc = 111; continue
            case 111:
                s0 = globals[93]
                s1 = 2
                if s0 <= s1 { pc = 223; continue }
                s0 = try crewAtSelectedIndex()
                l1 = s0
                s0 = mission.routes.clock
                if s0 <= 0 { pc = 144; continue }
                s0 = 3
                globals[93] = s0
                s0 = l1
                try undoCrewRouteStep(s0)
                s0 = l1
                s1 = 0
                try applyPlannedAction(s0, s1)
                try invalidateMissionMap()
                pc = 144; continue
            case 144:
                return
            case 145:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 223; continue }
                s0 = mission.routes.clock
                s1 = 599
                if s0 >= s1 { pc = 223; continue }
                s0 = globals[89]
                if s0 == 0 { pc = 189; continue }
                s0 = globals[89]
                s1 = 6
                if s0 == s1 { pc = 189; continue }
                s0 = globals[89]
                s1 = 3
                if s0 == s1 { pc = 189; continue }
                s0 = globals[89]
                s1 = 9
                if s0 != s1 { pc = 223; continue }
                pc = 189; continue
            case 189:
                s0 = globals[93]
                s1 = 2
                if s0 <= s1 { pc = 223; continue }
                s0 = 3
                globals[93] = s0
                s0 = try crewAtSelectedIndex()
                s1 = s0
                l1 = s1
                s1 = 2
                try object(s0)[crew: .action] = s1
                s0 = l1
                s1 = 1
                s2 = 0
                try applyCrewTool(s0, s1, s2)
                s0 = l1
                s1 = 0
                try object(s0).fields[260] = s1
                try invalidateMissionMap()
                pc = 223; continue
            case 223:
                return
            default: throw Fault.game
            }
        }
    }

    func handleMissionKey() throws {
        var l0 = 0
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
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[126]
                s1 = 999999
                if s0 == s1 { pc = 15; continue }
                s0 = globals[80]
                if s0 == 0 { pc = 16; continue }
                pc = 15; continue
            case 15:
                return
            case 16:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 38; continue }
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 38; continue }
                s0 = mission.crew.selectedMember
                s0 = try object(s0).fields[260] ?? 0
                if s0 == 0 { pc = 38; continue }
                return
            case 38:
                s0 = globals[126]
                globals[127] = s0
                s0 = globals[19]
                s1 = globals[126]
                s0 = actionForKey(s1)
                s1 = s0
                l0 = s1
                s1 = 12
                if s0 != s1 { pc = 97; continue }
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 139; continue }
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                if s0 != 0 { pc = 82; continue }
                s0 = 3
                globals[168] = s0
                pc = 139; continue
            case 82:
                s0 = 999999
                globals[126] = s0
                s0 = mission.crew.previousIndex
                try selectMissionCrew(s0)
                pc = 139; continue
            case 97:
                s0 = l0
                s1 = 13
                if s0 != s1 { pc = 139; continue }
                s0 = mission.crew.selectedMember
                if s0 == 0 { pc = 138; continue }
                s0 = mission.phaseCode
                if s0 != 0 { pc = 129; continue }
                s0 = 7
                s1 = -1
                s2 = 0
                s3 = 1
                s0 = try showTutorialHint(s0, s1, s2, s3)
                s0 = 0
                globals[114] = s0
                return
            case 129:
                s0 = 8
                s1 = -1
                s2 = 0
                s3 = 1
                s0 = try showTutorialHint(s0, s1, s2, s3)
                pc = 138; continue
            case 138:
                return
            case 139:
                s0 = globals[171]
                if s0 == 0 { pc = 149; continue }
                s0 = 0
                globals[171] = s0
                pc = 149; continue
            case 149:
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 275; continue }
                s0 = 0
                l1 = s0
                s0 = 0
                l2 = s0
                s0 = l0
                switch s0 {
                case 0: pc = 238
                case 1: pc = 265
                case 2: pc = 210
                case 3: pc = 229
                case 4: pc = 200
                case 5: pc = 220
                default: pc = 265
                }
                continue
            case 200:
                s0 = globals[16]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s0 = narrow32(0 &- s0)
                l1 = s0
                pc = 266; continue
            case 210:
                s0 = globals[18]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s0 = narrow32(0 &- s0)
                l2 = s0
                pc = 266; continue
            case 220:
                s0 = globals[16]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l1 = s0
                pc = 266; continue
            case 229:
                s0 = globals[18]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l2 = s0
                pc = 266; continue
            case 238:
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                if s0 != 0 { pc = 252; continue }
                s0 = 3
                globals[168] = s0
                return
            case 252:
                s0 = 999999
                globals[126] = s0
                s0 = mission.crew.previousIndex
                try selectMissionCrew(s0)
                return
            case 265:
                return
            case 266:
                s0 = l1
                s1 = l2
                s2 = 0
                s3 = 0
                s4 = 1
                try positionMapViewport(s0, s1, s2, s3, s4)
                return
            case 275:
                s0 = l0
                switch s0 {
                case 0: pc = 340
                case 1: pc = 384
                case 2, 3, 4, 5, 8: pc = 655
                case 6: pc = 471
                case 7: pc = 427
                case 9: pc = 448
                case 10: pc = 461
                case 11: pc = 373
                default: pc = 655
                }
                continue
            case 340:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 655; continue }
                s0 = try crewAtSelectedIndex()
                l1 = s0
                s0 = mission.routes.clock
                if s0 <= 0 { pc = 372; continue }
                s0 = l1
                try undoCrewRouteStep(s0)
                s0 = l1
                s1 = 0
                try applyPlannedAction(s0, s1)
                try invalidateMissionMap()
                s0 = 1
                globals[93] = s0
                pc = 372; continue
            case 372:
                return
            case 373:
                s0 = 999999
                globals[126] = s0
                s0 = -1
                try selectMissionCrew(s0)
                return
            case 384:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 655; continue }
                s0 = mission.routes.clock
                s1 = 599
                if s0 >= s1 { pc = 655; continue }
                s0 = try crewAtSelectedIndex()
                s1 = s0
                l1 = s1
                s1 = 2
                try object(s0)[crew: .action] = s1
                s0 = l1
                s1 = 1
                s2 = 0
                try applyCrewTool(s0, s1, s2)
                s0 = l1
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = 1
                globals[93] = s0
                try invalidateMissionMap()
                return
            case 427:
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 1
                s3 = 0
                s4 = 0
                try positionMapViewport(s0, s1, s2, s3, s4)
                pc = 649; continue
            case 448:
                s0 = mission.crew.selectedIndex
                mission.crew.previousIndex = s0
                s0 = -1
                mission.crew.selectedIndex = s0
                pc = 649; continue
            case 461:
                s0 = 999999
                globals[126] = s0
                try showMissionActionMenu()
                return
            case 471:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 649; continue }
                s0 = mission.crew.selectedMember
                s0 = try mapObjectFacingCrew(s0)
                s1 = s0
                l1 = s1
                if s0 == 0 { pc = 649; continue }
                s0 = 0
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 492; continue
            case 492:
                s0 = l3
                s1 = 12
                if s0 >= s1 { pc = 520; continue }
                s0 = globals[253]
                s1 = l1
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = l3
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 514; continue }
                l2 = narrow32(l2 &+ (1))
                pc = 514; continue
            case 514:
                l3 = narrow32(l3 &+ (1))
                pc = 492; continue
            case 520:
                s0 = l2
                if s0 <= 0 { pc = 649; continue }
                s0 = l2
                s1 = 2
                s0 = try matrix(s0, s1, "[B")
                l3 = s0
                s0 = l2
                s0 = try array(s0, "array")
                l4 = s0
                s0 = l2
                s1 = 1
                s0 = try matrix(s0, s1, "array")
                l5 = s0
                s0 = 0
                l2 = s0
                s0 = 0
                l6 = s0
                pc = 549; continue
            case 549:
                s0 = l6
                s1 = 12
                if s0 >= s1 { pc = 634; continue }
                s0 = globals[253]
                s1 = l1
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = l6
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 628; continue }
                s0 = l3
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 0
                s2 = 8
                try store(s0, s1, narrow8(s2))
                s0 = l3
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 1
                s2 = globals[146]
                s3 = l6
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s2 = narrow8(s2)
                try store(s0, s1, narrow8(s2))
                s0 = l5
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 0
                s2 = make("Integer")
                s3 = s2
                s4 = globals[253]
                s5 = l1
                s5 = try object(s5)[map: .kind] ?? 0
                s4 = try element(s4, s5)
                s5 = l6
                s4 = try element(s4, s5)
                try object(s3).number = s4
                try store(s0, s1, s2)
                s0 = l4
                s1 = l2
                s2 = 85
                s3 = l6
                s2 = narrow32(s2 &+ s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                l2 = narrow32(l2 &+ (1))
                pc = 628; continue
            case 628:
                l6 = narrow32(l6 &+ (1))
                pc = 549; continue
            case 634:
                s0 = 0
                s1 = 0
                s2 = 0
                s3 = l4
                s4 = l5
                s5 = l3
                s6 = 0
                s7 = 98
                s8 = 1
                try showChoiceMenu(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                pc = 649; continue
            case 649:
                s0 = 999999
                globals[126] = s0
                pc = 655; continue
            case 655:
                return
            default: throw Fault.game
            }
        }
    }

    func selectMissionCrew(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 10; continue }
                s0 = 1
                pc = 11; continue
            case 10:
                s0 = 0
                pc = 11; continue
            case 11:
                l1 = s0
                s0 = l0
                s1 = -1
                if s0 != s1 { pc = 55; continue }
                s0 = mission.crew.selectedIndex
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                mission.crew.selectedIndex = s0
                s0 = 1
                globals[31] = s0
                s0 = mission.crew.selectedIndex
                s1 = mission.crew.members
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 48; continue }
                s0 = mission.crew.selectedMember
                if s0 != 0 { pc = 60; continue }
                pc = 48; continue
            case 48:
                s0 = 0
                mission.crew.selectedIndex = s0
                pc = 60; continue
            case 55:
                s0 = l0
                s0 = narrow8(s0)
                mission.crew.selectedIndex = s0
                pc = 60; continue
            case 60:
                s0 = try crewAtSelectedIndex()
                mission.crew.selectedMember = s0
                s0 = mission.phaseCode
                if s0 != 0 { pc = 113; continue }
                s0 = mission.crew.selectedMember
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .route] ?? 0
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = mission.crew.selectedMember
                s1 = 1
                try restoreCrewRoutePosition(s0, s1)
                s0 = mission.crew.selectedMember
                s0 = try object(s0).fields[264] ?? 0
                mission.routes.clock = s0
                s0 = mission.crew.selectedMember
                s1 = 0
                try applyPlannedAction(s0, s1)
                pc = 113; continue
            case 113:
                s0 = mission.crew.selectedMember
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.crew.selectedMember
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 0
                s3 = 1
                s4 = 0
                try positionMapViewport(s0, s1, s2, s3, s4)
                s0 = mission.phaseCode
                if s0 == 0 { pc = 141; continue }
                s0 = l1
                if s0 == 0 { pc = 144; continue }
                pc = 141; continue
            case 141:
                try invalidateMissionMap()
                pc = 144; continue
            case 144:
                return
            default: throw Fault.game
            }
        }
    }

    func updateCrewOnMap() throws {
        var l0 = 0
        var l1 = 0
        var l2 = 0
        var l4 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                try centerMapOnCrewStart()
                s0 = 2
                globals[80] = s0
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 23; continue }
                s0 = try trainingProgressStep()
                globals[69] = s0
                pc = 27; continue
            case 23:
                s0 = 3
                globals[69] = s0
                pc = 27; continue
            case 27:
                s0 = mission.remainingTime
                s1 = mission.routes.clock
                s0 = narrow32(s0 &- s1)
                l0 = s0
                s0 = mission.crew.members
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                l1 = s0
                pc = 44; continue
            case 44:
                s0 = l1
                if s0 < 0 { pc = 434; continue }
                s0 = mission.crew.members
                s1 = l1
                s0 = try element(s0, s1)
                l2 = s0
                s0 = 2
                s1 = l2
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = mission.map.getawayColumn
                s1 = narrow32(s1 &- s2)
                s1 = absolute32(s1)
                s2 = l2
                s2 = try object(s2)[crew: .row] ?? 0
                s3 = mission.map.getawayRow
                s2 = narrow32(s2 &- s3)
                s2 = absolute32(s2)
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &* s1)
                s1 = s0
                s1 = l0
                if s0 > s1 { pc = 97; continue }
                s0 = l2
                s0 = try object(s0).fields[261] ?? 0
                if s0 <= 0 { pc = 247; continue }
                pc = 97; continue
            case 97:
                s0 = globals[108]
                s1 = -1
                if s0 == s1 { pc = 247; continue }
                s0 = globals[44]
                s1 = l2
                s1 = try object(s1)[crew: .id] ?? 0
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s1 = 1000
                s0 = narrow32(s0 &* s1)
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
                s0 = max(s0, s1)
                s1 = 1000
                s0 = narrow32(s0 / (try divisor(s1)))
                s0 = narrow16(s0)
                l4 = s0
                s0 = l2
                try clearCrewLoot(s0)
                s0 = l2
                s0 = try object(s0)[crew: .loot] ?? 0
                s1 = 0
                s2 = l4
                try store(s0, s1, narrow16(s2))
                s0 = l2
                try updateCrewEquipmentWeight(s0)
                s0 = globals[143]
                s1 = l2
                try appendItem(s0, s1)
                s0 = mission.crew.members
                s1 = l2
                s0 = try removeItem(s0, s1)
                s0 = l2
                s0 = try object(s0)[crew: .id] ?? 0
                if s0 != 0 { pc = 244; continue }
                s0 = 2
                globals[69] = s0
                pc = 244; continue
            case 244:
                pc = 428; continue
            case 247:
                s0 = l2
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 293; continue }
                s0 = l2
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 293; continue }
                s0 = l2
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 428; continue }
                s0 = l2
                s1 = 0
                try object(s0)[crew: .action] = s1
                s0 = l2
                s1 = 0
                try object(s0).fields[259] = s1
                s0 = l2
                s1 = 0
                try object(s0).fields[260] = s1
                pc = 428; continue
            case 293:
                s0 = globals[32]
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
                s2 = 50
                s1 = narrow32(s1 &* s2)
                s2 = 100
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &+ s1)
                globals[32] = s0
                s0 = l2
                s1 = 0
                try object(s0).fields[259] = s1
                s0 = l2
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l2
                s1 = mission.map.getawayColumn
                s2 = globals[40]
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l2
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .column] = s1
                s0 = l2
                s1 = mission.map.getawayRow
                s2 = globals[40]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l2
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .row] = s1
                pc = 428; continue
            case 428:
                l1 = narrow32(l1 &+ (-1))
                pc = 44; continue
            case 434:
                s0 = mission.crew.members
                s0 = try object(s0).data.isEmpty ? 1 : 0
                if s0 == 0 { pc = 455; continue }
                s0 = 0
                globals[79] = s0
                s0 = 4
                globals[80] = s0
                s0 = 4
                globals[78] = s0
                pc = 455; continue
            case 455:
                try layoutMapControls()
                try promptForGetaway()
                return
            default: throw Fault.game
            }
        }
    }

    func moveCrewOnMap(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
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
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = l0
                s1 = try mapObjectFacingCrew(s1)
                try object(s0)[crew: .actionTarget] = s1
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 != 0 { pc = 16; continue }
                return
            case 16:
                s0 = globals[252]
                s1 = l0
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 37; continue }
                return
            case 37:
                s0 = mission.map.columns
                s1 = l0
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .column] ?? 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .row] ?? 0
                s0 = try element(s0, s1)
                s1 = 12
                if s0 > s1 { pc = 80; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l0
                s2 = try object(s2)[crew: .row] ?? 0
                s0 = try isObjectPassable(s0, s1, s2)
                if s0 != 0 { pc = 80; continue }
                return
            case 80:
                s0 = mission.phaseCode
                if s0 != 0 { pc = 110; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .workState] ?? 0
                if s0 <= 0 { pc = 123; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .workState] ?? 0
                s1 = mission.routes.clock
                if s0 > s1 { pc = 123; continue }
                return
            case 110:
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 123; continue }
                return
            case 123:
                s0 = mission.map.changedObjects
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l0
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try mappedValue(s0, for: s1)
                s1 = s0
                l1 = s1
                if s0 == 0 { pc = 185; continue }
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 185; continue }
                s0 = l1
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s0 = try element(s0, s1)
                if s0 < 0 { pc = 185; continue }
                s0 = 0
                s1 = 0
                s2 = 171
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 185:
                s0 = 0
                l2 = s0
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try isMapObjectUnavailable(s0)
                s1 = s0
                l4 = s1
                if s0 == 0 { pc = 205; continue }
                s0 = 1
                l3 = s0
                pc = 237; continue
            case 205:
                s0 = 3
                l3 = s0
                s0 = 0
                l5 = s0
                pc = 210; continue
            case 210:
                s0 = l5
                s1 = 3
                if s0 >= s1 { pc = 237; continue }
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l5
                s0 = try element(s0, s1)
                s1 = 116
                if s0 != s1 { pc = 231; continue }
                l3 = narrow32(l3 &+ (-1))
                pc = 231; continue
            case 231:
                l5 = narrow32(l5 &+ (1))
                pc = 210; continue
            case 237:
                s0 = l3
                if s0 != 0 { pc = 262; continue }
                s0 = 0
                s1 = 0
                s2 = 170
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 262:
                s0 = l3
                s1 = 2
                s0 = try matrix(s0, s1, "[B")
                l5 = s0
                s0 = l3
                s0 = try array(s0, "array")
                l6 = s0
                s0 = l4
                if s0 == 0 { pc = 304; continue }
                s0 = l5
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 0
                s2 = 49
                try store(s0, s1, narrow8(s2))
                s0 = l5
                s1 = 0
                s0 = try element(s0, s1)
                s1 = 1
                s2 = 0
                try store(s0, s1, narrow8(s2))
                s0 = l6
                s1 = 0
                s2 = 119
                try store(s0, s1, narrow16(s2))
                pc = 370; continue
            case 304:
                s0 = 0
                l7 = s0
                pc = 307; continue
            case 307:
                s0 = l7
                s1 = 3
                if s0 >= s1 { pc = 370; continue }
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l7
                s0 = try element(s0, s1)
                s1 = 116
                if s0 == s1 { pc = 364; continue }
                s0 = l5
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 0
                s2 = 8
                try store(s0, s1, narrow8(s2))
                s0 = l5
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 1
                s2 = l0
                s2 = try object(s2)[crew: .equipment] ?? 0
                s3 = l7
                s2 = try element(s2, s3)
                s2 = try toolIndex(s2)
                try store(s0, s1, narrow8(s2))
                s0 = l6
                s1 = l2
                s2 = l0
                s2 = try object(s2)[crew: .equipment] ?? 0
                s3 = l7
                s2 = try element(s2, s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                l2 = narrow32(l2 &+ (1))
                pc = 364; continue
            case 364:
                l7 = narrow32(l7 &+ (1))
                pc = 307; continue
            case 370:
                s0 = 8
                s1 = 0
                s2 = 0
                s3 = l6
                s4 = 0
                s5 = l5
                s6 = 0
                s7 = 139
                s8 = 2
                try showChoiceMenu(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func toolActionForObject(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = -1
                l2 = s0
                s0 = globals[253]
                s1 = l0
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = l1
                s0 = try element(s0, s1)
                if s0 <= 0 { pc = 43; continue }
                s0 = l1
                s0 = try toolLabelID(s0)
                s1 = 113
                if s0 == s1 { pc = 36; continue }
                s0 = l1
                s0 = try toolLabelID(s0)
                s1 = 114
                if s0 != s1 { pc = 41; continue }
                pc = 36; continue
            case 36:
                s0 = 5
                l2 = s0
                pc = 43; continue
            case 41:
                s0 = 4
                l2 = s0
                pc = 43; continue
            case 43:
                s0 = l2
                s1 = -1
                if s0 == s1 { pc = 69; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l0
                s2 = try object(s2)[crew: .row] ?? 0
                s0 = try isObjectPassable(s0, s1, s2)
                if s0 != 0 { pc = 69; continue }
                s0 = -2
                l2 = s0
                pc = 69; continue
            case 69:
                s0 = l2
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func isObjectPassable(_ a0: Int, _ a1: Int, _ a2: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        let l2 = a2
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
                l3 = s0
                s0 = 0
                l5 = s0
                pc = 5; continue
            case 5:
                s0 = l5
                s1 = 4
                if s0 >= s1 { pc = 71; continue }
                s0 = l0
                s0 = try object(s0)[map: .orientation] ?? 0
                s1 = l5
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l4 = s1
                s1 = 3
                if s0 <= s1 { pc = 28; continue }
                l4 = narrow32(l4 &+ (-4))
                pc = 28; continue
            case 28:
                s0 = l1
                s1 = l0
                s1 = try object(s1)[map: .column] ?? 0
                s2 = globals[33]
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l4
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 != s1 { pc = 65; continue }
                s0 = l2
                s1 = l0
                s1 = try object(s1)[map: .row] ?? 0
                s2 = globals[33]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l4
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                if s0 != s1 { pc = 65; continue }
                pc = 71; continue
            case 65:
                l5 = narrow32(l5 &+ (1))
                pc = 5; continue
            case 71:
                s0 = globals[252]
                s1 = l0
                s1 = try object(s1)[map: .kind] ?? 0
                s0 = try element(s0, s1)
                s1 = 5
                s0 = try element(s0, s1)
                s1 = l5
                s1 = narrow8(s1)
                s0 = try bitIsSet(s0, s1)
                if s0 == 0 { pc = 92; continue }
                s0 = 1
                l3 = s0
                pc = 92; continue
            case 92:
                s0 = l3
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func crewAtSelectedIndex() throws -> Int {
        var s0 = 0
        var s1 = 0
        s0 = mission.crew.members
        s1 = mission.crew.selectedIndex
        s0 = try element(s0, s1)
        return s0
    }

    @discardableResult func toolLabelID(_ index: Int) throws -> Int {
        narrow16(index &+ 104)
    }

    @discardableResult func handleMissionTouch(_ x: Int, _ y: Int) throws -> Int {
        if mission.crew.selectedMember == 0, x < narrow32(globals[16] >> 1) {
            let statusBarHeight = try element(element(globals[251], 9), 3)
            if y > narrow32(globals[17] &- statusBarHeight) {
                if globals[80] != 0 {
                    try selectMissionCrew(mission.crew.previousIndex)
                } else {
                    globals[126] = globals[278]
                    try handleMissionKey()
                }
                return 1
            }
        }

        let centerRegion = try element(globals[283], 3)
        let horizontal = narrow32(x &- (try element(centerRegion, 0)))
        let vertical = narrow32(y &- (try element(centerRegion, 2)))
        let horizontalDistance = narrow32(abs(horizontal))
        let verticalDistance = narrow32(abs(vertical))
        if horizontalDistance > verticalDistance {
            globals[126] = horizontal < 0 ? 52 : 54
        } else {
            globals[126] = vertical < 0 ? 50 : 56
        }
        try handleMissionKey()
        return 1
    }
}
