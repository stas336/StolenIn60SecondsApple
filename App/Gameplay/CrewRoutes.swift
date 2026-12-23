import Foundation

extension Game {
    func initializeCrewMember(_ handle: Int, _ id: Int) throws {
        let member = try object(handle)
        member[crew: .route] = make("Vector")
        member[crew: .loot] = try array(6)
        member[crew: .equipment] = try array(3, "[B")
        member[crew: .id] = id
        try clearCrewEquipment(handle, 0)
    }

    func resetCrewRoute(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        s0 = mission.routes.stepIndices
        s1 = 0
        s2 = 0
        try store(s0, s1, s2)
        s0 = l0
        s1 = mission.map.getawayColumn
        try object(s0)[crew: .column] = s1
        s0 = l0
        s1 = mission.map.getawayRow
        try object(s0)[crew: .row] = s1
        s0 = l0
        s1 = 0
        try object(s0).fields[261] = s1
        s0 = l0
        s0 = try object(s0)[crew: .route] ?? 0
        try clearCollection(s0)
        s0 = l0
        s0 = try object(s0)[crew: .route] ?? 0
        s1 = make("i")
        s2 = s1
        s3 = l0
        s3 = try object(s3)[crew: .column] ?? 0
        s4 = l0
        s4 = try object(s4)[crew: .row] ?? 0
        s5 = 0
        s6 = 0
        s7 = 0
        try initializeRouteStep(s2, s3, s4, s5, s6, s7)
        try appendItem(s0, s1)
        return
    }

    func restoreCrewRoutePosition(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var l2 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[80]
                s1 = 3
                if s0 != s1 { pc = 13; continue }
                s0 = l0
                s1 = 2
                try object(s0)[crew: .action] = s1
                return
            case 13:
                s0 = globals[80]
                s1 = 2
                if s0 != s1 { pc = 110; continue }
                s0 = l0
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = mission.map.getawayColumn
                if s0 != s1 { pc = 43; continue }
                s0 = l0
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = mission.map.getawayRow
                if s0 != s1 { pc = 43; continue }
                pc = 194; continue
            case 43:
                s0 = mission.routes.stepIndices
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                s0 = try element(s0, s1)
                s1 = 3
                if s0 >= s1 { pc = 104; continue }
                s0 = l0
                s1 = globals[41]
                s2 = l0
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = try element(s1, s2)
                s2 = mission.routes.stepIndices
                s3 = l0
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = try element(s2, s3)
                s1 = try element(s1, s2)
                s1 = try routeStepAction(s1)
                try object(s0)[crew: .action] = s1
                s0 = l0
                s1 = globals[41]
                s2 = l0
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = try element(s1, s2)
                s2 = mission.routes.stepIndices
                s3 = l0
                s3 = try object(s3)[crew: .id] ?? 0
                s2 = try element(s2, s3)
                s1 = try element(s1, s2)
                s1 = try routeStepDirection(s1)
                try object(s0)[crew: .direction] = s1
                return
            case 104:
                s0 = l0
                s1 = 0
                try object(s0)[crew: .action] = s1
                return
            case 110:
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s0 = try object(s0).data.count
                if s0 <= 0 { pc = 194; continue }
                s0 = l0
                s0 = try object(s0).fields[264] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .route] ?? 0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 194; continue }
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s1 = l0
                s1 = try object(s1).fields[264] ?? 0
                s0 = try element(s0, s1)
                l2 = s0
                s0 = l0
                s1 = l2
                s1 = try routeStepAction(s1)
                try object(s0)[crew: .action] = s1
                s0 = l1
                if s0 == 0 { pc = 177; continue }
                s0 = l0
                s1 = l2
                s1 = try object(s1).routeStep.column
                try object(s0)[crew: .column] = s1
                s0 = l0
                s1 = l2
                s1 = try object(s1).routeStep.row
                try object(s0)[crew: .row] = s1
                pc = 177; continue
            case 177:
                s0 = l0
                s1 = l2
                s1 = try routeStepDirection(s1)
                try object(s0)[crew: .direction] = s1
                s0 = l0
                s1 = l2
                s1 = try routeStepMovement(s1)
                try object(s0).fields[269] = s1
                return
            case 194:
                s0 = l0
                s1 = 0
                try object(s0)[crew: .action] = s1
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func currentRouteStep(_ a0: Int) throws -> Int {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        s0 = l0
        s1 = l0
        s1 = try object(s1).fields[264] ?? 0
        s0 = try crewRouteStep(s0, s1)
        return s0
    }

    @discardableResult func crewRouteStep(_ a0: Int, _ a1: Int) throws -> Int {
        let l0 = a0
        let l1 = a1
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s0 = try object(s0).data.count
                if s0 <= 0 { pc = 33; continue }
                s0 = l1
                s1 = l0
                s1 = try object(s1)[crew: .route] ?? 0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 33; continue }
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s1 = l1
                s0 = try element(s0, s1)
                return s0
            case 33:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    func appendCrewRouteStep(_ a0: Int, _ a1: Int) throws {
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
        var s6 = 0
        var s7 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0)[crew: .column] ?? 0
                l3 = s0
                s0 = l0
                s0 = try object(s0)[crew: .row] ?? 0
                l4 = s0
                s0 = 0
                l5 = s0
                pc = 14; continue
            case 14:
                s0 = l5
                s1 = l1
                if s0 >= s1 { pc = 139; continue }
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s1 = mission.routes.clock
                s2 = l5
                s1 = narrow32(s1 &+ s2)
                s0 = try element(s0, s1)
                s1 = s0
                l2 = s1
                s1 = l3
                try object(s0).routeStep.column = s1
                s0 = l2
                s1 = l4
                try object(s0).routeStep.row = s1
                s0 = l2
                s1 = l0
                s1 = try object(s1)[crew: .action] ?? 0
                try setRouteStepAction(s0, s1)
                s0 = l2
                s1 = l0
                s1 = try object(s1)[crew: .direction] ?? 0
                try setRouteStepDirection(s0, s1)
                s0 = l2
                s1 = l0
                s1 = try object(s1).fields[269] ?? 0
                try setRouteStepMovement(s0, s1)
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 110; continue }
                s0 = l3
                s1 = globals[33]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l0
                s2 = try object(s2)[crew: .direction] ?? 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l3 = s0
                s0 = l4
                s1 = globals[33]
                s2 = 1
                s1 = try element(s1, s2)
                s2 = l0
                s2 = try object(s2)[crew: .direction] ?? 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l4 = s0
                pc = 110; continue
            case 110:
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s1 = make("i")
                s2 = s1
                s3 = l3
                s4 = l4
                s5 = 0
                s6 = l0
                s6 = try object(s6)[crew: .direction] ?? 0
                s7 = 0
                try initializeRouteStep(s2, s3, s4, s5, s6, s7)
                try appendItem(s0, s1)
                l5 = narrow32(l5 &+ (1))
                pc = 14; continue
            case 139:
                return
            default: throw Fault.game
            }
        }
    }

    func undoCrewRouteStep(_ a0: Int) throws {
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = mission.routes.clock
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                s0 = l0
                s0 = try object(s0).fields[264] ?? 0
                if s0 != 0 { pc = 21; continue }
                s0 = 1
                pc = 22; continue
            case 21:
                s0 = 0
                pc = 22; continue
            case 22:
                l2 = s0
                s0 = l0
                s1 = l2
                try restoreCrewRoutePosition(s0, s1)
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s0 = narrow16(s0)
                l3 = s0
                s0 = l0
                s0 = try object(s0)[crew: .direction] ?? 0
                l4 = s0
                s0 = mission.routes.clock
                l5 = s0
                s0 = 0
                l6 = s0
                s0 = 0
                l7 = s0
                s0 = l0
                s0 = try hasActiveCrewAction(s0)
                if s0 == 0 { pc = 251; continue }
                s0 = l0
                s1 = l0
                s1 = try mapObjectFacingCrew(s1)
                try object(s0)[crew: .actionTarget] = s1
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 251; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                switch s0 {
                case 3: pc = 248
                case 4: pc = 104
                case 5: pc = 110
                default: pc = 251
                }
                continue
            case 104:
                s0 = 1
                l6 = s0
                pc = 251; continue
            case 110:
                s0 = 1
                l6 = s0
                s0 = l0
                s1 = mission.map.changedObjects
                s2 = l0
                s2 = try object(s2)[crew: .column] ?? 0
                s3 = l0
                s3 = try object(s3)[crew: .row] ?? 0
                s2 = try mapCoordinateKey(s2, s3)
                s1 = try mappedValue(s1, for: s2)
                try object(s0)[crew: .actionTarget] = s1
                s0 = l0
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 1
                s3 = 1
                s4 = l0
                s4 = try object(s4).fields[264] ?? 0
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s5 = 5
                s4 = narrow32(s4 &+ s5)
                s5 = l0
                s5 = try object(s5)[crew: .actionTarget] ?? 0
                s5 = try object(s5)[map: .value] ?? 0
                s6 = 114
                if s5 != s6 { pc = 171; continue }
                s5 = 1
                pc = 172; continue
            case 171:
                s5 = 0
                pc = 172; continue
            case 172:
                s6 = 0
                try applyExplosionToNearbyObjects(s0, s1, s2, s3, s4, s5, s6)
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .value] ?? 0
                s1 = 114
                if s0 != s1 { pc = 227; continue }
                s0 = l0
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 1
                s3 = 1
                s4 = l0
                s4 = try object(s4).fields[264] ?? 0
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                s5 = 5
                s4 = narrow32(s4 &+ s5)
                s5 = l0
                s5 = try object(s5)[crew: .actionTarget] ?? 0
                s5 = try object(s5)[map: .value] ?? 0
                s6 = 114
                if s5 != s6 { pc = 222; continue }
                s5 = 1
                pc = 223; continue
            case 222:
                s5 = 0
                pc = 223; continue
            case 223:
                s6 = 1
                try applyExplosionToNearbyObjects(s0, s1, s2, s3, s4, s5, s6)
                pc = 227; continue
            case 227:
                s0 = mission.map.changedObjects
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l0
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try removeMappedValue(s0, for: s1)
                pc = 251; continue
            case 248:
                s0 = 1
                l7 = s0
                pc = 251; continue
            case 251:
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = l3
                if s0 != s1 { pc = 467; continue }
                s0 = l0
                s0 = try object(s0)[crew: .direction] ?? 0
                s1 = l4
                if s0 != s1 { pc = 467; continue }
                s0 = l0
                s1 = 1
                try object(s0).fields[260] = s1
                s0 = mission.routes.clock
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow16(s0)
                mission.routes.clock = s0
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s1 = mission.routes.clock
                try removeItem(s0, at: s1)
                s0 = l0
                s1 = mission.routes.clock
                try object(s0).fields[264] = s1
                s0 = l0
                s0 = try object(s0).fields[264] ?? 0
                if s0 <= 0 { pc = 317; continue }
                s0 = l0
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                pc = 317; continue
            case 317:
                s0 = l0
                s1 = l2
                if s1 != 0 { pc = 326; continue }
                s1 = 1
                pc = 327; continue
            case 326:
                s1 = 0
                pc = 327; continue
            case 327:
                try restoreCrewRoutePosition(s0, s1)
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 385; continue }
                s0 = l0
                s1 = mission.routes.clock
                try object(s0).fields[264] = s1
                s0 = l0
                s1 = s0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = globals[33]
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .column] = s1
                s0 = l0
                s1 = s0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = globals[33]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[crew: .direction] ?? 0
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .row] = s1
                pc = 385; continue
            case 385:
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 2
                if s0 != s1 { pc = 400; continue }
                s0 = l0
                s1 = mission.routes.clock
                try object(s0).fields[264] = s1
                pc = 400; continue
            case 400:
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s1 = mission.routes.clock
                s0 = try element(s0, s1)
                s1 = s0
                l1 = s1
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                try object(s0).routeStep.column = s1
                s0 = l1
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                try object(s0).routeStep.row = s1
                s0 = l1
                s1 = 0
                try setRouteStepAction(s0, s1)
                s0 = l1
                s1 = l0
                s1 = try object(s1)[crew: .direction] ?? 0
                try setRouteStepDirection(s0, s1)
                s0 = l1
                s1 = l0
                s1 = try object(s1).fields[269] ?? 0
                try setRouteStepMovement(s0, s1)
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 == s1 { pc = 467; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 2
                if s0 != s1 { pc = 251; continue }
                pc = 467; continue
            case 467:
                s0 = l0
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l6
                if s0 == 0 { pc = 510; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = mission.routes.clock
                if s0 <= s1 { pc = 510; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .workProgress] ?? 0
                s1 = l5
                if s0 > s1 { pc = 510; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = 0
                try object(s0)[map: .workProgress] = s1
                pc = 510; continue
            case 510:
                s0 = l7
                if s0 == 0 { pc = 548; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .workState] ?? 0
                s1 = mission.routes.clock
                if s0 <= s1 { pc = 548; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .workState] ?? 0
                s1 = l5
                if s0 > s1 { pc = 548; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = 0
                try object(s0)[map: .workState] = s1
                pc = 548; continue
            case 548:
                return
            default: throw Fault.game
            }
        }
    }

    func clearCrewRoute(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s0 = try object(s0).data.count
                s1 = 1
                if s0 <= s1 { pc = 31; continue }
                s0 = l0
                s0 = try object(s0)[crew: .route] ?? 0
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow16(s0)
                mission.routes.clock = s0
                s0 = l0
                try undoCrewRouteStep(s0)
                pc = 0; continue
            case 31:
                s0 = l0
                try resetCrewRoute(s0)
                return
            default: throw Fault.game
            }
        }
    }

    func skipRepeatedCrewActions(_ a0: Int, _ a1: Int, _ a2: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = l1
                if s0 != s1 { pc = 35; continue }
                s0 = l0
                s0 = try object(s0)[crew: .direction] ?? 0
                s1 = l2
                if s0 != s1 { pc = 35; continue }
                s0 = l0
                s1 = 0
                try restoreCrewRoutePosition(s0, s1)
                s0 = l0
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                pc = 0; continue
            case 35:
                s0 = l0
                s1 = s0
                s1 = try object(s1).fields[264] ?? 0
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s1 = narrow16(s1)
                try object(s0).fields[264] = s1
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func updateCrewAction(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.routes.clock
                s1 = 599
                if s0 < s1 { pc = 11; continue }
                s0 = 0
                return s0
            case 11:
                s0 = 0
                l1 = s0
                s0 = 0
                l2 = s0
                s0 = globals[126]
                s1 = 999999
                if s0 != s1 { pc = 36; continue }
                s0 = globals[19]
                s1 = globals[127]
                s0 = try currentCrewAction(s0, s1)
                l3 = s0
                pc = 51; continue
            case 36:
                s0 = 999999
                globals[127] = s0
                s0 = globals[19]
                s1 = globals[126]
                s0 = actionForKey(s1)
                l3 = s0
                pc = 51; continue
            case 51:
                s0 = l3
                switch s0 {
                case 2: pc = 84
                case 3: pc = 94
                case 4: pc = 104
                case 5: pc = 114
                default: pc = 121
                }
                continue
            case 84:
                s0 = l0
                s1 = 1
                try object(s0)[crew: .direction] = s1
                s0 = 1
                l2 = s0
                pc = 121; continue
            case 94:
                s0 = l0
                s1 = 3
                try object(s0)[crew: .direction] = s1
                s0 = 1
                l2 = s0
                pc = 121; continue
            case 104:
                s0 = l0
                s1 = 0
                try object(s0)[crew: .direction] = s1
                s0 = 1
                l2 = s0
                pc = 121; continue
            case 114:
                s0 = l0
                s1 = 2
                try object(s0)[crew: .direction] = s1
                s0 = 1
                l2 = s0
                pc = 121; continue
            case 121:
                s0 = l2
                if s0 == 0 { pc = 207; continue }
                s0 = l0
                s1 = mission.phaseCode
                if s1 != 0 { pc = 136; continue }
                s1 = 1
                pc = 137; continue
            case 136:
                s1 = 0
                pc = 137; continue
            case 137:
                s0 = try checkCrewDestination(s0, s1)
                if s0 == 0 { pc = 171; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 1
                if s0 != s1 { pc = 164; continue }
                s0 = l0
                s1 = 2
                try object(s0)[crew: .action] = s1
                s0 = 999999
                globals[126] = s0
                pc = 212; continue
            case 164:
                s0 = l0
                try moveCrewOnMap(s0)
                pc = 212; continue
            case 171:
                s0 = l0
                s1 = mission.phaseCode
                if s1 != 0 { pc = 182; continue }
                s1 = 1
                pc = 183; continue
            case 182:
                s1 = 0
                pc = 183; continue
            case 183:
                s0 = try checkCrewAlarmZone(s0, s1)
                if s0 == 0 { pc = 199; continue }
                s0 = l0
                s1 = 1
                try object(s0)[crew: .action] = s1
                s0 = 1
                l1 = s0
                pc = 212; continue
            case 199:
                s0 = l0
                s1 = 2
                try object(s0)[crew: .action] = s1
                pc = 212; continue
            case 207:
                s0 = l0
                s1 = 2
                try object(s0)[crew: .action] = s1
                pc = 212; continue
            case 212:
                s0 = l1
                return s0
            default: throw Fault.game
            }
        }
    }

    func resetCrewPosition(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = mission.routes.stepIndices
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                s2 = 0
                try store(s0, s1, s2)
                s0 = l0
                s1 = 0
                try object(s0).fields[264] = s1
                s0 = l0
                s0 = try currentRouteStep(s0)
                l1 = s0
                s0 = l0
                s1 = 0
                try object(s0)[crew: .action] = s1
                s0 = l1
                if s0 == 0 { pc = 49; continue }
                s0 = l0
                s1 = l1
                s1 = try object(s1).routeStep.column
                try object(s0)[crew: .column] = s1
                s0 = l0
                s1 = l1
                s1 = try object(s1).routeStep.row
                try object(s0)[crew: .row] = s1
                s0 = l0
                s1 = 0
                try object(s0).fields[259] = s1
                pc = 49; continue
            case 49:
                s0 = l0
                s1 = 0
                try object(s0).fields[260] = s1
                s0 = l0
                s1 = 0
                try object(s0)[crew: .actionTarget] = s1
                s0 = l0
                s1 = 0
                try object(s0).fields[261] = s1
                s0 = l0
                try updateCrewEquipmentWeight(s0)
                return
            default: throw Fault.game
            }
        }
    }

    func applyCrewTool(_ a0: Int, _ a1: Int, _ a2: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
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
                s0 = l0
                s1 = 1
                try object(s0).fields[260] = s1
                s0 = mission.phaseCode
                if s0 != 0 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 5
                if s0 != s1 { pc = 60; continue }
                s0 = mission.map.changedObjects
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l0
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s0 = try containsKey(s0, s1)
                if s0 == 0 { pc = 60; continue }
                s0 = 0
                s1 = 0
                s2 = 172
                s3 = 0
                s4 = values([126], "array")
                s5 = 137
                try showMessage(s0, s1, s2, s3, s4, s5)
                return
            case 60:
                s0 = l0
                s1 = l1
                try appendCrewRouteStep(s0, s1)
                s0 = mission.routes.clock
                s1 = l1
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = narrow32(s0 &+ s1)
                s0 = narrow16(s0)
                mission.routes.clock = s0
                s0 = l0
                s1 = l2
                try applyPlannedAction(s0, s1)
                s0 = mission.routes.clock
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow16(s0)
                mission.routes.clock = s0
                s0 = l0
                s0 = try hasActiveCrewAction(s0)
                if s0 == 0 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                if s0 == 0 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                switch s0 {
                case 3: pc = 438
                case 4: pc = 136
                case 5: pc = 277
                default: pc = 562
                }
                continue
            case 136:
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = mission.routes.clock
                try object(s0)[map: .workProgress] = s1
                try invalidateMissionMap()
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l0
                s1 = try object(s1).fields[269] ?? 0
                s0 = try element(s0, s1)
                s1 = 115
                if s0 != s1 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .value] ?? 0
                if s0 == 0 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 <= 0 { pc = 562; continue }
                s0 = mission.requiredLoot
                s1 = l0
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .value] ?? 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0).fields[263] ?? 0
                s1 = globals[45]
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .value] ?? 0
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[44]
                s2 = l0
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                if s0 <= s1 { pc = 562; continue }
                s0 = globals[44]
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try crewEquipmentWeight(s1)
                s0 = narrow32(s0 &- s1)
                s1 = globals[45]
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .value] ?? 0
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 >= s1 { pc = 268; continue }
                s0 = 186
                globals[26] = s0
                pc = 562; continue
            case 268:
                s0 = 185
                globals[26] = s0
                pc = 562; continue
            case 277:
                s0 = l0
                s1 = make("a")
                s2 = s1
                s3 = 9
                s4 = l0
                s4 = try object(s4)[crew: .column] ?? 0
                s5 = l0
                s5 = try object(s5)[crew: .row] ?? 0
                s6 = l0
                s6 = try object(s6)[crew: .direction] ?? 0
                s7 = 1
                s8 = l0
                s8 = try object(s8)[crew: .equipment] ?? 0
                s9 = l0
                s9 = try object(s9).fields[269] ?? 0
                s8 = try element(s8, s9)
                s9 = 0
                try initializeMapObject(s2, s3, s4, s5, s6, s7, s8, s9)
                try object(s0)[crew: .actionTarget] = s1
                s0 = l0
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 1
                s3 = 0
                s4 = mission.routes.clock
                s5 = 5
                s4 = narrow32(s4 &+ s5)
                s5 = l0
                s5 = try object(s5)[crew: .actionTarget] ?? 0
                s5 = try object(s5)[map: .value] ?? 0
                s6 = 114
                if s5 != s6 { pc = 344; continue }
                s5 = 1
                pc = 345; continue
            case 344:
                s5 = 0
                pc = 345; continue
            case 345:
                s6 = 0
                try applyExplosionToNearbyObjects(s0, s1, s2, s3, s4, s5, s6)
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .value] ?? 0
                s1 = 114
                if s0 != s1 { pc = 397; continue }
                s0 = l0
                s0 = try object(s0)[crew: .column] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .row] ?? 0
                s2 = 1
                s3 = 0
                s4 = mission.routes.clock
                s5 = 5
                s4 = narrow32(s4 &+ s5)
                s5 = l0
                s5 = try object(s5)[crew: .actionTarget] ?? 0
                s5 = try object(s5)[map: .value] ?? 0
                s6 = 114
                if s5 != s6 { pc = 392; continue }
                s5 = 1
                pc = 393; continue
            case 392:
                s5 = 0
                pc = 393; continue
            case 393:
                s6 = 1
                try applyExplosionToNearbyObjects(s0, s1, s2, s3, s4, s5, s6)
                pc = 397; continue
            case 397:
                s0 = mission.map.changedObjects
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l0
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s0 = try setMappedValue(s0, s2, for: s1)
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = mission.routes.clock
                s2 = 5
                s1 = narrow32(s1 &+ s2)
                s1 = narrow16(s1)
                try object(s0)[map: .workProgress] = s1
                try invalidateMissionMap()
                pc = 562; continue
            case 438:
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s1 = mission.routes.clock
                try object(s0)[map: .workState] = s1
                try invalidateMissionMap()
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .value] ?? 0
                if s0 == 0 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 <= 0 { pc = 562; continue }
                s0 = mission.requiredLoot
                s1 = l0
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .value] ?? 0
                s0 = try element(s0, s1)
                if s0 > 0 { pc = 562; continue }
                s0 = l0
                s0 = try object(s0).fields[263] ?? 0
                s1 = globals[45]
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .value] ?? 0
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[44]
                s2 = l0
                s2 = try object(s2)[crew: .id] ?? 0
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                if s0 <= s1 { pc = 562; continue }
                s0 = globals[44]
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try crewEquipmentWeight(s1)
                s0 = narrow32(s0 &- s1)
                s1 = globals[45]
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .value] ?? 0
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 >= s1 { pc = 556; continue }
                s0 = 186
                globals[26] = s0
                pc = 562; continue
            case 556:
                s0 = 185
                globals[26] = s0
                pc = 562; continue
            case 562:
                s0 = mission.phaseCode
                s1 = 1
                if s0 != s1 { pc = 645; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 5
                if s0 != s1 { pc = 645; continue }
                s0 = l0
                s1 = make("a")
                s2 = s1
                s3 = 9
                s4 = l0
                s4 = try object(s4)[crew: .column] ?? 0
                s5 = l0
                s5 = try object(s5)[crew: .row] ?? 0
                s6 = l0
                s6 = try object(s6)[crew: .direction] ?? 0
                s7 = 0
                s8 = l0
                s8 = try object(s8)[crew: .equipment] ?? 0
                s9 = l0
                s9 = try object(s9).fields[269] ?? 0
                s8 = try element(s8, s9)
                s9 = 0
                try initializeMapObject(s2, s3, s4, s5, s6, s7, s8, s9)
                try object(s0)[crew: .actionTarget] = s1
                s0 = mission.map.changedObjects
                s1 = l0
                s1 = try object(s1)[crew: .column] ?? 0
                s2 = l0
                s2 = try object(s2)[crew: .row] ?? 0
                s1 = try mapCoordinateKey(s1, s2)
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s0 = try setMappedValue(s0, s2, for: s1)
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 0
                s2 = l1
                try store(s0, s1, narrow8(s2))
                pc = 645; continue
            case 645:
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func hasActiveCrewAction(_ a0: Int) throws -> Int {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 4
                if s0 == s1 { pc = 24; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 5
                if s0 == s1 { pc = 24; continue }
                s0 = l0
                s0 = try object(s0)[crew: .action] ?? 0
                s1 = 3
                if s0 != s1 { pc = 26; continue }
                pc = 24; continue
            case 24:
                s0 = 1
                return s0
            case 26:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func collectMissionLoot(_ a0: Int) throws -> Int {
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
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .value] ?? 0
                if s0 == 0 { pc = 148; continue }
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .contents] ?? 0
                if s0 <= 0 { pc = 148; continue }
                s0 = globals[44]
                s1 = l0
                s1 = try object(s1)[crew: .id] ?? 0
                s0 = try element(s0, s1)
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l0
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                s0 = narrow32(s0 &- s1)
                s1 = globals[45]
                s2 = l0
                s2 = try object(s2)[crew: .actionTarget] ?? 0
                s2 = try object(s2)[map: .value] ?? 0
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                if s0 < s1 { pc = 99; continue }
                s0 = l0
                s0 = try object(s0)[crew: .loot] ?? 0
                s1 = l0
                s1 = try object(s1)[crew: .actionTarget] ?? 0
                s1 = try object(s1)[map: .value] ?? 0
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = l0
                s3 = try object(s3)[crew: .actionTarget] ?? 0
                s3 = try object(s3)[map: .contents] ?? 0
                s2 = narrow32(s2 &+ s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                s0 = l0
                s1 = s0
                s1 = try object(s1)[crew: .carriedWeight] ?? 0
                s2 = globals[45]
                s3 = l0
                s3 = try object(s3)[crew: .actionTarget] ?? 0
                s3 = try object(s3)[map: .value] ?? 0
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &+ s2)
                s1 = narrow8(s1)
                try object(s0)[crew: .carriedWeight] = s1
                s0 = 1
                return s0
            case 99:
                s0 = l0
                s0 = try object(s0)[crew: .actionTarget] ?? 0
                s0 = try object(s0)[map: .liveProgress] ?? 0
                s1 = 1
                s2 = 8
                try store(s0, s1, narrow8(s2))
                s0 = 0
                s1 = 2
                s1 = try array(s1, "[B")
                s2 = s1
                s3 = 0
                s4 = 5
                try store(s2, s3, narrow8(s4))
                s2 = s1
                s3 = 1
                s4 = l0
                s4 = try object(s4)[crew: .id] ?? 0
                try store(s2, s3, narrow8(s4))
                s2 = 184
                s3 = 0
                s4 = values([126], "array")
                s5 = 41
                s6 = l0
                s6 = try object(s6)[crew: .id] ?? 0
                s5 = narrow32(s5 &+ s6)
                s5 = narrow16(s5)
                try showMessage(s0, s1, s2, s3, s4, s5)
                pc = 148; continue
            case 148:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func updateCrewDestination(_ a0: Int) throws -> Int {
        let l0 = a0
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
                globals[271] = s0
                s0 = l0
                s0 = try object(s0)[crew: .row] ?? 0
                s1 = globals[33]
                s2 = 1
                s1 = try element(s1, s2)
                s2 = l0
                s2 = try object(s2)[crew: .direction] ?? 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                globals[272] = s0
                s0 = globals[271]
                if s0 < 0 { pc = 68; continue }
                s0 = globals[271]
                s1 = mission.map.width
                if s0 >= s1 { pc = 68; continue }
                s0 = globals[272]
                if s0 < 0 { pc = 68; continue }
                s0 = globals[272]
                s1 = mission.map.height
                if s0 >= s1 { pc = 68; continue }
                s0 = 1
                return s0
            case 68:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    func clearCrewEquipment(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var l2 = 0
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
                pc = 2; continue
            case 2:
                s0 = l2
                s1 = 3
                if s0 >= s1 { pc = 67; continue }
                s0 = l1
                if s0 == 0 { pc = 53; continue }
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 116
                if s0 == s1 { pc = 53; continue }
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l2
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 53; continue }
                s0 = globals[149]
                s1 = globals[146]
                s2 = l0
                s2 = try object(s2)[crew: .equipment] ?? 0
                s3 = l2
                s2 = try element(s2, s3)
                s2 = try toolIndex(s2)
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                globals[149] = s0
                pc = 53; continue
            case 53:
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l2
                s2 = 116
                try store(s0, s1, narrow8(s2))
                l2 = narrow32(l2 &+ (1))
                pc = 2; continue
            case 67:
                s0 = l0
                s1 = 0
                try object(s0)[crew: .carriedWeight] = s1
                return
            default: throw Fault.game
            }
        }
    }

    func clearCrewLoot(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 1
                l1 = s0
                pc = 2; continue
            case 2:
                s0 = l1
                s1 = l0
                s1 = try object(s1)[crew: .loot] ?? 0
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 24; continue }
                s0 = l0
                s0 = try object(s0)[crew: .loot] ?? 0
                s1 = l1
                s2 = 0
                try store(s0, s1, narrow16(s2))
                l1 = narrow32(l1 &+ (1))
                pc = 2; continue
            case 24:
                return
            default: throw Fault.game
            }
        }
    }

    func updateCrewEquipmentWeight(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        s0 = l0
        s1 = l0
        s1 = try crewEquipmentWeight(s1)
        try object(s0)[crew: .carriedWeight] = s1
        return
    }

    @discardableResult func crewEquipmentWeight(_ a0: Int) throws -> Int {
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
                s0 = 0
                l1 = s0
                s0 = 0
                l2 = s0
                pc = 4; continue
            case 4:
                s0 = l2
                s1 = 3
                if s0 >= s1 { pc = 54; continue }
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l2
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 48; continue }
                s0 = l0
                s0 = try object(s0)[crew: .equipment] ?? 0
                s1 = l2
                s0 = try element(s0, s1)
                s1 = 116
                if s0 == s1 { pc = 48; continue }
                s0 = l1
                s1 = globals[146]
                s2 = l0
                s2 = try object(s2)[crew: .equipment] ?? 0
                s3 = l2
                s2 = try element(s2, s3)
                s2 = try toolIndex(s2)
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l1 = s0
                pc = 48; continue
            case 48:
                l2 = narrow32(l2 &+ (1))
                pc = 4; continue
            case 54:
                s0 = l1
                return s0
            default: throw Fault.game
            }
        }
    }

    func initializeCrewCatalog() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        s0 = 29
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = values([0, 0, 35, 80, 65, 20, 0, 0, 30, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = values([22, 18, 14, 30, 20, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = values([0, 55, 35, 55, 45, 25, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = values([25, 20, 17, 15, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 5
        s3 = values([14, 8, 0, 20, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 6
        s3 = values([0, 0, 0, 0, 0, 0, 50, 30, 15, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 7
        s3 = values([15, 10, 8, 12, 0, 0, 30, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 8
        s3 = values([25, 20, 17, 15, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 9
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 10
        s3 = values([17, 11, 0, 20, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 11
        s3 = values([15, 10, 0, 0, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 12
        s3 = values([0, 0, 35, 70, 20, 15, 0, 0, 25, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 13
        s3 = values([14, 8, 0, 20, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 14
        s3 = values([20, 15, 15, 30, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 15
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 16
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 17
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 18
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 19
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 20
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 21
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 22
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 23
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 24
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 25
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 26
        s3 = values([17, 10, 0, 20, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 27
        s3 = values([17, 10, 0, 20, 0, 0, 0, 0, 0, 15, 8, 0], "[B")
        try store(s1, s2, s3)
        s1 = s0
        s2 = 28
        s3 = values([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], "[B")
        try store(s1, s2, s3)
        globals[253] = s0
        s0 = values([0, 0, 0, 0, 0], "array")
        mission.routes.stepIndices = s0
        return
    }

    func initializeRouteStep(_ reference: Int, _ column: Int, _ row: Int,
                             _ action: Int, _ direction: Int, _ movement: Int) throws {
        let step = try object(reference)
        step.routeStep.column = column
        step.routeStep.row = row
        try setRouteStepAction(reference, action)
        try setRouteStepDirection(reference, direction)
        try setRouteStepMovement(reference, movement)
    }

    func setRouteStepAction(_ reference: Int, _ action: Int) throws {
        try object(reference).routeStep.action = action
    }

    func setRouteStepDirection(_ reference: Int, _ direction: Int) throws {
        try object(reference).routeStep.direction = direction
    }

    func setRouteStepMovement(_ reference: Int, _ movement: Int) throws {
        try object(reference).routeStep.movement = movement
    }

    func routeStepAction(_ reference: Int) throws -> Int {
        try object(reference).routeStep.action
    }

    func routeStepDirection(_ reference: Int) throws -> Int {
        try object(reference).routeStep.direction
    }

    func routeStepMovement(_ reference: Int) throws -> Int {
        try object(reference).routeStep.movement
    }
}
