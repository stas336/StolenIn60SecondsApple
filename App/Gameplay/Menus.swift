import Foundation

extension Game {
    func showSystemMenu() throws {
        var l0 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        s0 = values([190, 209, 199], "array")
        l0 = s0
        s0 = 3
        s1 = 0
        s2 = l0
        s3 = 128
        s3 = try localizedGlyphs(s3)
        s4 = 2
        try showMenu(s0, s1, s2, s3, s4)
        return
    }

    func showMenu(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int) throws {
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
        s0 = l0
        s1 = l1
        s2 = l2
        s3 = 0
        s4 = l3
        s5 = l4
        try configureMenu(s0, s1, s2, s3, s4, s5)
        return
    }

    func configureMenu(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = 22
                if s0 != s1 { pc = 10; continue }
                s0 = 1
                globals[232] = s0
                pc = 10; continue
            case 10:
                s0 = 1
                globals[216] = s0
                try resetMenuLayout()
                s0 = l0
                globals[217] = s0
                s0 = l1
                globals[219] = s0
                s0 = l2
                globals[222] = s0
                s0 = l3
                globals[223] = s0
                s0 = l4
                globals[220] = s0
                s0 = l5
                s0 = try array(s0, "array")
                globals[221] = s0
                s0 = globals[221]
                s1 = 0
                s2 = 126
                try store(s0, s1, narrow16(s2))
                s0 = l5
                s1 = 2
                if s0 != s1 { pc = 65; continue }
                s0 = globals[221]
                s1 = 1
                s2 = 127
                try store(s0, s1, narrow16(s2))
                pc = 65; continue
            case 65:
                try openConfiguredMenu()
                return
            default: throw Fault.game
            }
        }
    }

    func showCompactChoiceMenu(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int, _ a7: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        let l7 = a7
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var s7 = 0
        var s8 = 0
        s0 = 1
        globals[233] = s0
        s0 = l0
        s1 = 0
        s2 = l1
        s3 = l2
        s4 = l3
        s5 = l4
        s6 = l5
        s7 = l6
        s8 = l7
        try showChoiceMenu(s0, s1, s2, s3, s4, s5, s6, s7, s8)
        return
    }

    func showChoiceMenu(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int, _ a7: Int, _ a8: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        let l7 = a7
        let l8 = a8
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var s4 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 2
                globals[216] = s0
                try resetMenuLayout()
                s0 = l0
                globals[217] = s0
                s0 = l2
                globals[219] = s0
                s0 = l3
                globals[222] = s0
                s0 = l4
                globals[223] = s0
                s0 = l7
                try setMessageCaption(s0)
                s0 = l5
                globals[228] = s0
                s0 = l1
                globals[227] = s0
                s0 = l8
                s0 = try array(s0, "array")
                globals[221] = s0
                s0 = globals[221]
                s1 = 0
                s2 = 126
                try store(s0, s1, narrow16(s2))
                s0 = l8
                s1 = 2
                if s0 != s1 { pc = 65; continue }
                s0 = globals[221]
                s1 = 1
                s2 = 127
                try store(s0, s1, narrow16(s2))
                pc = 65; continue
            case 65:
                s0 = l3
                s0 = try object(s0).data.count
                s0 = try array(s0, "array")
                globals[226] = s0
                s0 = l6
                if s0 == 0 { pc = 90; continue }
                s0 = l6
                s1 = 0
                s2 = globals[226]
                s3 = 0
                s4 = l6
                s4 = try object(s4).data.count
                try copyArray(s0, from: s1, to: s2, at: s3, count: s4)
                pc = 90; continue
            case 90:
                try openConfiguredMenu()
                return
            default: throw Fault.game
            }
        }
    }

    func showMessage(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        var s0 = 0
        var s1 = 0
        s0 = 0
        globals[216] = s0
        try resetMenuLayout()
        s0 = l0
        globals[217] = s0
        s0 = l4
        globals[221] = s0
        s0 = l5
        try setMessageCaption(s0)
        s0 = l2
        s1 = l3
        try setFormattedMessage(s0, s1)
        s0 = l1
        globals[219] = s0
        try openConfiguredMenu()
        return
    }

    func showMessageWithCaption(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        var s0 = 0
        var s1 = 0
        s0 = 0
        globals[216] = s0
        try resetMenuLayout()
        s0 = l0
        globals[217] = s0
        s0 = l4
        globals[221] = s0
        s0 = l5
        s1 = l6
        try setFormattedMessageCaption(s0, s1)
        s0 = l2
        s1 = l3
        try setFormattedMessage(s0, s1)
        s0 = l1
        globals[219] = s0
        try openConfiguredMenu()
        return
    }

    func handleMenuSelection() throws {
        let previousScene = globals[97]
        globals[233] = 0
        globals[232] = 0

        let handled = switch Scene(rawValue: globals[99]) {
        case .mission: try handleMissionMenuSelection() != 0
        case .startup: try handleMainMenuSelection() != 0
        case .office: try handleOfficeMenuSelection() != 0
        default: false
        }
        if !handled, globals[97] == previousScene {
            globals[97] = globals[99]
        }
        globals[126] = Self.noKey
    }

    func openConfiguredMenu() throws {
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[97]
                s1 = 2
                if s0 == s1 { pc = 13; continue }
                s0 = globals[97]
                globals[99] = s0
                pc = 13; continue
            case 13:
                try layoutMenu()
                s0 = 2
                globals[97] = s0
                s0 = 0
                globals[157] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func leaveScoreEntry() throws {
        var s0 = 0
        s0 = 0
        globals[106] = s0
        s0 = 0
        globals[97] = s0
        s0 = 25
        globals[165] = s0
        return
    }

    @discardableResult func handleMainMenuSelection() throws -> Int {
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
                s0 = globals[217]
                switch s0 {
                case 4: pc = 76
                case 21: pc = 213
                case 22: pc = 218
                case 27: pc = 526
                case 37: pc = 629
                case 43: pc = 123
                case 44: pc = 168
                case 45: pc = 722
                default: pc = 797
                }
                continue
            case 76:
                try applySoundSettings()
                s0 = globals[86]
                s1 = globals[170]
                s2 = 0
                s1 = try element(s1, s2)
                if s0 == s1 { pc = 110; continue }
                s0 = globals[170]
                s1 = 0
                s0 = try element(s0, s1)
                globals[86] = s0
                s0 = globals[86]
                if s0 != 0 { pc = 110; continue }
                s0 = globals[107]
                try stopSound(s0)
                pc = 110; continue
            case 110:
                s0 = globals[170]
                s1 = 1
                s0 = try element(s0, s1)
                globals[85] = s0
                try showMainMenu()
                s0 = 1
                return s0
            case 123, 168:
                try showMainMenu()
                return 1
            case 213:
                try showMainMenu()
                s0 = 1
                return s0
            case 218:
                s0 = globals[218]
                s0 = try object(s0).number
                switch s0 {
                case 200: pc = 444
                case 201, 206, 207: pc = 523
                case 202: pc = 314
                case 203: pc = 420
                case 204: pc = 383
                case 205: pc = 346
                case 208: pc = 288
                case 209: pc = 293
                case 210: pc = 425
                case 211: pc = 430
                default: pc = 523
                }
                continue
            case 288:
                try showSoundSettings()
                s0 = 1
                return s0
            case 293:
                s0 = 0
                s1 = 0
                s2 = 8
                s3 = 0
                s4 = values([126], "array")
                s5 = MessageID.helpPrompt.rawValue
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 314:
                s0 = 21
                s1 = 0
                s2 = 144
                s3 = 1
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = globals[1]
                try store(s4, s5, s6)
                s4 = values([126], "array")
                s5 = 202
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 346:
                s0 = 43
                s1 = 0
                s2 = 145
                s3 = 1
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = globals[1]
                try store(s4, s5, s6)
                s4 = values([126, 127], "array")
                s5 = 205
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 383:
                s0 = 44
                s1 = 0
                s2 = 145
                s3 = 1
                s3 = try array(s3, "array")
                s4 = s3
                s5 = 0
                s6 = globals[1]
                try store(s4, s5, s6)
                s4 = values([126, 127], "array")
                s5 = 204
                try showMessage(s0, s1, s2, s3, s4, s5)
                s0 = 1
                return s0
            case 420:
                try showHighScoreMenu()
                s0 = 1
                return s0
            case 425:
                try showImportantNotice()
                s0 = 1
                return s0
            case 430:
                s0 = 0
                globals[106] = s0
                s0 = 1
                globals[177] = s0
                s0 = 0
                globals[105] = s0
                s0 = 1
                return s0
            case 444:
                s0 = globals[95]
                if s0 == 0 { pc = 481; continue }
                s0 = 27
                s1 = 0
                s2 = values([193, 194], "array")
                s3 = try localizedGlyphs(.loading)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                pc = 521; continue
            case 481:
                s0 = 37
                s1 = 0
                s2 = values([201, 195, 196, 197], "array")
                s3 = try localizedGlyphs(.difficulty)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                pc = 521; continue
            case 521:
                s0 = 1
                return s0
            case 523:
                pc = 797; continue
            case 526:
                s0 = globals[218]
                if s0 != 0 { pc = 537; continue }
                try showMainMenu()
                s0 = 1
                return s0
            case 537:
                s0 = globals[218]
                s0 = try object(s0).number
                switch s0 {
                case 193: pc = 572
                case 194: pc = 585
                default: pc = 627
                }
                continue
            case 572:
                loadProgress()
                try loadMissionSave()
                s0 = 3
                globals[168] = s0
                pc = 627; continue
            case 585:
                s0 = 37
                s1 = 0
                s2 = values([201, 195, 196, 197], "array")
                s3 = try localizedGlyphs(.difficulty)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                s0 = 1
                return s0
            case 627:
                s0 = 1
                return s0
            case 629:
                s0 = globals[218]
                if s0 != 0 { pc = 640; continue }
                try showMainMenu()
                s0 = 1
                return s0
            case 640:
                s0 = globals[218]
                s0 = try object(s0).number
                switch s0 {
                case 195: pc = 699
                case 196: pc = 706
                case 197: pc = 713
                case 198, 199, 200: pc = 717
                case 201: pc = 692
                default: pc = 717
                }
                continue
            case 692:
                s0 = -1
                globals[108] = s0
                pc = 717; continue
            case 699:
                s0 = 0
                globals[108] = s0
                pc = 717; continue
            case 706:
                s0 = 1
                globals[108] = s0
                pc = 717; continue
            case 713:
                s0 = 2
                globals[108] = s0
                pc = 717; continue
            case 717:
                try startNewCampaign()
                s0 = 1
                return s0
            case 722:
                s0 = globals[218]
                if s0 != 0 { pc = 733; continue }
                try showMainMenu()
                s0 = 1
                return s0
            case 733:
                s0 = globals[218]
                s0 = try object(s0).number
                switch s0 {
                case 214: pc = 768
                case 215: pc = 777
                case 216: pc = 789
                default: pc = 795
                }
                continue
            case 768:
                s0 = -1
                globals[130] = s0
                try openHighScores()
                s0 = 1
                return s0
            case 777:
                try resetHighScores()
                s0 = -1
                globals[130] = s0
                try openHighScores()
                s0 = 1
                return s0
            case 789:
                s0 = 4
                globals[168] = s0
                s0 = 1
                return s0
            case 795:
                s0 = 1
                return s0
            case 797:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    func startNewCampaign() throws {
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                deleteCampaignSave()
                s0 = -1
                globals[145] = s0
                s0 = 3
                globals[163] = s0
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 23; continue }
                s0 = 50
                pc = 26; continue
            case 23:
                s0 = 4000
                pc = 26; continue
            case 26:
                globals[149] = s0
                s0 = globals[108]
                s1 = -1
                if s0 != s1 { pc = 40; continue }
                s0 = 1
                pc = 42; continue
            case 40:
                s0 = 7
                pc = 42; continue
            case 42:
                s0 = narrow8(s0)
                try prepareMission(s0)
                saveProgress()
                deleteMissionSave()
                return
            default: throw Fault.game
            }
        }
    }

    func resetHighScores() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        s0 = 5
        s0 = try array(s0, "array")
        s1 = s0
        s2 = 0
        s3 = 251
        s3 = try localizedGlyphs(s3)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 1
        s3 = 252
        s3 = try localizedGlyphs(s3)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 2
        s3 = 253
        s3 = try localizedGlyphs(s3)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 3
        s3 = 254
        s3 = try localizedGlyphs(s3)
        try store(s1, s2, s3)
        s1 = s0
        s2 = 4
        s3 = 255
        s3 = try localizedGlyphs(s3)
        try store(s1, s2, s3)
        s1 = values([100000, 50000, 30000, 20000, 10000], "array")
        saveHighScores(s0, s1)
        return
    }

    func showStartupNotice() throws {
        var s0 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                globals[172] = s0
                s0 = globals[173]
                if s0 == 0 { pc = 35; continue }
                try resetHighScores()
                s0 = globals[241]
                if s0 == 0 { pc = 25; continue }
                try showMainMenu()
                pc = 28; continue
            case 25:
                try showImportantNotice()
                pc = 28; continue
            case 28:
                s0 = 0
                globals[173] = s0
                pc = 38; continue
            case 35:
                try showMainMenu()
                pc = 38; continue
            case 38:
                return
            default: throw Fault.game
            }
        }
    }

    func showMainMenu() throws {
        var entries: [MessageID] = [.gameMenu, .settingsMenu, .helpMenu]
        if globals[241] == 0 { entries.append(.importantNotice) }
        entries += [.highScores, .credits]
        if globals[282] != 0 { entries += [.gameWebsite, .moreGames] }
        entries.append(.exit)
        globals[165] = 25
        try showMenu(22, 0, values(entries.map(\.rawValue)), localizedGlyphs(.mainMenuTitle), 1)
    }

    func showHighScoreMenu() throws {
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
                s0 = globals[132]
                if s0 == 0 { pc = 31; continue }
                s0 = values([214, 215, 216], "array")
                l0 = s0
                pc = 47; continue
            case 31:
                s0 = values([214, 215], "array")
                l0 = s0
                pc = 47; continue
            case 47:
                s0 = 25
                globals[165] = s0
                s0 = 45
                s1 = 0
                s2 = l0
                s3 = try localizedGlyphs(.highScores)
                s4 = 2
                try showMenu(s0, s1, s2, s3, s4)
                return
            default: throw Fault.game
            }
        }
    }

    func showImportantNotice() throws {
        globals[165] = 25
        try showMessage(21, values([5, 6], "[B"), MessageID.startupNotice.rawValue,
                        0, values([126]), MessageID.importantNotice.rawValue)
    }

    func openHighScores() throws {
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
                s0 = 2
                try loadSceneSprites(s0)
                s0 = loadHighScores()
                globals[129] = s0
                s0 = globals[18]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = 6
                s2 = globals[235]
                s3 = 3
                s2 = narrow32(s2 &+ s3)
                s1 = narrow32(s1 &* s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                globals[182] = s0
                s0 = globals[182]
                s1 = globals[235]
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                globals[183] = s0
                s0 = globals[130]
                s1 = -1
                if s0 <= s1 { pc = 217; continue }
                s0 = -1
                globals[130] = s0
                s0 = 0
                l0 = s0
                pc = 54; continue
            case 54:
                s0 = l0
                s1 = 5
                if s0 >= s1 { pc = 217; continue }
                s0 = globals[129]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l0
                s0 = try element(s0, s1)
                s1 = globals[149]
                if s0 >= s1 { pc = 211; continue }
                s0 = l0
                globals[130] = s0
                s0 = 3
                l1 = s0
                pc = 86; continue
            case 86:
                s0 = l1
                s1 = globals[130]
                if s0 < s1 { pc = 163; continue }
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = l1
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = globals[129]
                s3 = 0
                s2 = try element(s2, s3)
                s3 = l1
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[129]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l1
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = globals[129]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = l1
                s2 = try element(s2, s3)
                try store(s0, s1, s2)
                l1 = narrow32(l1 &+ (-1))
                pc = 86; continue
            case 163:
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[130]
                s2 = 207
                s2 = try localizedGlyphs(s2)
                try store(s0, s1, s2)
                s0 = globals[129]
                s1 = 1
                s0 = try element(s0, s1)
                s1 = l0
                s2 = globals[149]
                try store(s0, s1, s2)
                s0 = 0
                globals[131] = s0
                pc = 217; continue
            case 211:
                l0 = narrow32(l0 &+ (1))
                pc = 54; continue
            case 217:
                s0 = 4
                globals[97] = s0
                s0 = 1
                globals[110] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func drawScoreEntry(_ a0: Int) throws {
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 1
                globals[100] = s0
                s0 = 16
                s1 = globals[234]
                s0 = narrow32(s0 &* s1)
                l2 = s0
                s0 = globals[166]
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s1 = l2
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &- s1)
                l3 = s0
                s0 = globals[110]
                if s0 == 0 { pc = 290; continue }
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                l5 = s0
                s0 = globals[129]
                s1 = 1
                s0 = try element(s0, s1)
                l6 = s0
                s0 = globals[140]
                if s0 > 0 { pc = 77; continue }
                s0 = globals[141]
                s1 = globals[251]
                s2 = 28
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                if s0 <= s1 { pc = 112; continue }
                pc = 77; continue
            case 77:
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
                pc = 112; continue
            case 112:
                s0 = globals[28]
                s1 = 7
                s2 = 0
                s3 = globals[140]
                s4 = globals[141]
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = globals[28]
                try drawTiledBackground(s0)
                s0 = globals[28]
                s1 = 203
                s1 = try localizedGlyphs(s1)
                s2 = globals[166]
                s3 = 1
                s2 = narrow32(s2 &>> (s3 & 31))
                s3 = try localizedGlyphs(.highScores)
                s3 = try object(s3).data.count
                s4 = globals[234]
                s3 = narrow32(s3 &* s4)
                s4 = 1
                s3 = narrow32(s3 &>> (s4 & 31))
                s2 = narrow32(s2 &- s3)
                s3 = globals[182]
                try drawGlyphs(s0, s1, s2, s3)
                s0 = globals[183]
                l1 = s0
                s0 = 0
                l7 = s0
                pc = 174; continue
            case 174:
                s0 = l7
                s1 = 5
                if s0 >= s1 { pc = 269; continue }
                s0 = globals[130]
                s1 = l7
                if s0 == s1 { pc = 201; continue }
                s0 = globals[28]
                s1 = l5
                s2 = l7
                s1 = try element(s1, s2)
                s2 = l3
                s3 = l1
                try drawGlyphs(s0, s1, s2, s3)
                pc = 201; continue
            case 201:
                s0 = l3
                s1 = l2
                s0 = narrow32(s0 &+ s1)
                s1 = l6
                s2 = l7
                s1 = try element(s1, s2)
                s1 = string(String(s1))
                s1 = try object(s1).text.utf16.count
                s2 = globals[234]
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                l4 = s0
                s0 = globals[28]
                s1 = string("$")
                s2 = l4
                s3 = globals[234]
                s2 = narrow32(s2 &- s3)
                s3 = l1
                try drawString(s0, s1, s2, s3)
                s0 = globals[28]
                s1 = l6
                s2 = l7
                s1 = try element(s1, s2)
                s1 = string(String(s1))
                s2 = l4
                s3 = l1
                try drawString(s0, s1, s2, s3)
                s0 = l1
                s1 = globals[235]
                s2 = 3
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                l7 = narrow32(l7 &+ (1))
                pc = 174; continue
            case 269:
                s0 = values([126], "array")
                globals[221] = s0
                s0 = globals[28]
                try drawSoftKeys(s0)
                s0 = 0
                globals[110] = s0
                pc = 290; continue
            case 290:
                s0 = l0
                s1 = globals[27]
                s2 = 0
                s3 = 0
                s4 = 0
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = globals[183]
                l1 = s0
                s0 = globals[130]
                if s0 < 0 { pc = 436; continue }
                s0 = 0
                l4 = s0
                pc = 313; continue
            case 313:
                s0 = l4
                s1 = 5
                if s0 >= s1 { pc = 436; continue }
                s0 = globals[130]
                s1 = l4
                if s0 != s1 { pc = 422; continue }
                s0 = l0
                s1 = globals[129]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = l4
                s1 = try element(s1, s2)
                s2 = l3
                s3 = l1
                try drawGlyphs(s0, s1, s2, s3)
                s0 = 0
                l5 = s0
                pc = 352; continue
            case 352:
                s0 = l5
                s1 = 5
                if s0 >= s1 { pc = 419; continue }
                s0 = l5
                s1 = globals[131]
                if s0 != s1 { pc = 413; continue }
                s0 = globals[92]
                s1 = 12
                if s0 <= s1 { pc = 413; continue }
                s0 = l0
                s1 = 256
                s1 = try localizedGlyphs(s1)
                s2 = l3
                s3 = l5
                s4 = globals[234]
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                s3 = l1
                s4 = 2
                s3 = narrow32(s3 &+ s4)
                try drawGlyphs(s0, s1, s2, s3)
                s0 = l3
                s1 = l5
                s2 = globals[234]
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = l1
                s2 = globals[234]
                s3 = globals[235]
                try layoutMenuTouchRegions(s0, s1, s2, s3)
                pc = 413; continue
            case 413:
                l5 = narrow32(l5 &+ (1))
                pc = 352; continue
            case 419:
                pc = 436; continue
            case 422:
                s0 = l1
                s1 = globals[235]
                s2 = 3
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                l4 = narrow32(l4 &+ (1))
                pc = 313; continue
            case 436:
                s0 = 0
                globals[100] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func updateScoreEntry() throws {
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[89]
                if s0 == 0 { pc = 14; continue }
                s0 = globals[89]
                s1 = 6
                if s0 != s1 { pc = 28; continue }
                pc = 14; continue
            case 14:
                s0 = globals[93]
                s1 = 2
                if s0 <= s1 { pc = 28; continue }
                try handleScoreEntryKey()
                s0 = 3
                globals[93] = s0
                pc = 28; continue
            case 28:
                return
            default: throw Fault.game
            }
        }
    }

    func handleScoreEntryKey() throws {
        var l0 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var s3 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 1
                globals[93] = s0
                s0 = globals[174]
                s1 = globals[126]
                s0 = actionForKey(s1)
                s1 = s0
                l0 = s1
                s1 = 12
                if s0 == s1 { pc = 24; continue }
                s0 = l0
                if s0 != 0 { pc = 62; continue }
                pc = 24; continue
            case 24:
                s0 = globals[130]
                if s0 < 0 { pc = 59; continue }
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[129]
                s2 = 1
                s1 = try element(s1, s2)
                saveHighScores(s0, s1)
                pc = 59; continue
            case 59:
                try leaveScoreEntry()
                pc = 62; continue
            case 62:
                s0 = globals[130]
                if s0 >= 0 { pc = 69; continue }
                return
            case 69:
                s0 = l0
                switch s0 {
                case 2: pc = 100
                case 3: pc = 129
                case 4: pc = 158
                case 5: pc = 169
                default: pc = 177
                }
                continue
            case 100:
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[130]
                s0 = try element(s0, s1)
                s1 = globals[131]
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                pc = 177; continue
            case 129:
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[130]
                s0 = try element(s0, s1)
                s1 = globals[131]
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 &+ s3)
                s2 = narrow16(s2)
                try store(s0, s1, narrow16(s2))
                pc = 177; continue
            case 158:
                s0 = globals[131]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[131] = s0
                pc = 177; continue
            case 169:
                s0 = globals[131]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[131] = s0
                pc = 177; continue
            case 177:
                s0 = 0
                s1 = globals[131]
                s2 = 4
                s1 = min(s1, s2)
                s0 = max(s0, s1)
                globals[131] = s0
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[130]
                s0 = try element(s0, s1)
                s1 = globals[131]
                s0 = try element(s0, s1)
                s1 = 52
                if s0 <= s1 { pc = 239; continue }
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[130]
                s0 = try element(s0, s1)
                s1 = globals[131]
                s2 = 0
                try store(s0, s1, narrow16(s2))
                pc = 239; continue
            case 239:
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[130]
                s0 = try element(s0, s1)
                s1 = globals[131]
                s0 = try element(s0, s1)
                if s0 >= 0 { pc = 286; continue }
                s0 = globals[129]
                s1 = 0
                s0 = try element(s0, s1)
                s1 = globals[130]
                s0 = try element(s0, s1)
                s1 = globals[131]
                s2 = 52
                try store(s0, s1, narrow16(s2))
                pc = 286; continue
            case 286:
                return
            default: throw Fault.game
            }
        }
    }

    func setScrollingMessage(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        var s0 = 0
        var s1 = 0
        s0 = l0
        globals[157] = s0
        s0 = l1
        globals[158] = s0
        s0 = l2
        globals[159] = s0
        s0 = l3
        globals[160] = s0
        s0 = l4
        s0 = narrow8(s0)
        globals[161] = s0
        s0 = globals[158]
        s1 = globals[160]
        s0 = narrow32(s0 &+ s1)
        globals[162] = s0
        return
    }

    func drawScrollingMessage(_ a0: Int) throws {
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
                s0 = globals[157]
                if s0 == 0 { pc = 66; continue }
                s0 = globals[135]
                s1 = globals[137]
                if s0 != s1 { pc = 24; continue }
                s0 = globals[136]
                s1 = globals[138]
                if s0 == s1 { pc = 31; continue }
                pc = 24; continue
            case 24:
                s0 = globals[97]
                s1 = 1
                if s0 != s1 { pc = 66; continue }
                pc = 31; continue
            case 31:
                s0 = globals[171]
                if s0 != 0 { pc = 43; continue }
                s0 = globals[113]
                if s0 == 0 { pc = 66; continue }
                pc = 43; continue
            case 43:
                s0 = l0
                s1 = globals[157]
                s2 = globals[162]
                s3 = globals[159]
                s4 = globals[158]
                s5 = globals[158]
                s6 = globals[160]
                s5 = narrow32(s5 &+ s6)
                try drawClippedGlyphs(s0, s1, s2, s3, s4, s5)
                pc = 66; continue
            case 66:
                return
            default: throw Fault.game
            }
        }
    }

    func updateScrollingMessage() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[157]
                if s0 == 0 { pc = 141; continue }
                s0 = globals[171]
                if s0 != 0 { pc = 18; continue }
                s0 = globals[113]
                if s0 == 0 { pc = 141; continue }
                pc = 18; continue
            case 18:
                s0 = globals[161]
                s1 = -2
                if s0 != s1 { pc = 37; continue }
                s0 = globals[124]
                s1 = 3
                if s0 <= s1 { pc = 37; continue }
                s0 = -1
                globals[161] = s0
                pc = 37; continue
            case 37:
                s0 = globals[161]
                s1 = -1
                if s0 != s1 { pc = 67; continue }
                s0 = globals[162]
                s1 = globals[157]
                s1 = try object(s1).data.count
                s2 = globals[234]
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[158]
                s2 = globals[160]
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 67; continue }
                return
            case 67:
                s0 = globals[161]
                s1 = -2
                if s0 <= s1 { pc = 83; continue }
                s0 = globals[162]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[162] = s0
                pc = 83; continue
            case 83:
                s0 = globals[162]
                s1 = globals[157]
                s1 = try object(s1).data.count
                s2 = globals[234]
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                s1 = globals[158]
                if s0 >= s1 { pc = 141; continue }
                s0 = globals[158]
                s1 = globals[160]
                s0 = narrow32(s0 &+ s1)
                globals[162] = s0
                s0 = globals[161]
                s1 = -1
                if s0 <= s1 { pc = 141; continue }
                s0 = globals[161]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                s0 = narrow8(s0)
                globals[161] = s0
                s0 = globals[161]
                if s0 > 0 { pc = 141; continue }
                s0 = 0
                globals[157] = s0
                s0 = 0
                globals[171] = s0
                pc = 141; continue
            case 141:
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func toolIndex(_ labelID: Int) throws -> Int {
        narrow8(labelID &- 104)
    }

    func resetMenuLayout() throws {
        var s0 = 0
        s0 = 0
        globals[193] = s0
        s0 = 0
        globals[203] = s0
        s0 = 0
        globals[188] = s0
        s0 = 0
        globals[189] = s0
        s0 = 0
        globals[190] = s0
        s0 = 0
        globals[191] = s0
        s0 = 0
        globals[196] = s0
        s0 = 0
        globals[194] = s0
        s0 = 0
        globals[195] = s0
        s0 = 0
        globals[205] = s0
        s0 = 0
        globals[204] = s0
        s0 = 0
        globals[207] = s0
        s0 = 0
        globals[192] = s0
        s0 = 0
        globals[206] = s0
        s0 = 0
        globals[212] = s0
        s0 = 0
        globals[218] = s0
        s0 = 0
        globals[219] = s0
        s0 = 0
        globals[220] = s0
        s0 = 0
        globals[221] = s0
        s0 = 0
        globals[222] = s0
        s0 = 0
        globals[223] = s0
        s0 = 0
        globals[224] = s0
        s0 = 0
        globals[208] = s0
        s0 = 0
        globals[225] = s0
        s0 = 0
        globals[226] = s0
        s0 = 0
        globals[227] = s0
        s0 = 0
        globals[228] = s0
        s0 = 0
        globals[229] = s0
        return
    }

    func layoutMenu() throws {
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
                globals[213] = s0
                s0 = globals[16]
                s1 = 2
                s0 = narrow32(s0 &- s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                l0 = s0
                s0 = globals[17]
                s1 = 3
                s0 = narrow32(s0 &- s1)
                s1 = 3
                s0 = narrow32(s0 &- s1)
                s1 = globals[217]
                s2 = 22
                if s1 != s2 { pc = 33; continue }
                s1 = 0
                pc = 38; continue
            case 33:
                s1 = globals[187]
                s2 = 5
                s1 = narrow32(s1 &- s2)
                pc = 38; continue
            case 38:
                s0 = narrow32(s0 &- s1)
                globals[193] = s0
                s0 = globals[99]
                if s0 != 0 { pc = 51; continue }
                l0 = narrow32(l0 &+ (4))
                pc = 51; continue
            case 51:
                s0 = globals[235]
                s1 = globals[235]
                s2 = 5
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[203] = s0
                s0 = 4
                s1 = globals[203]
                s0 = narrow32(s0 &+ s1)
                globals[192] = s0
                s0 = globals[220]
                s0 = try object(s0).data.count
                s1 = 6
                s0 = narrow32(s0 &+ s1)
                globals[190] = s0
                s0 = globals[216]
                if s0 != 0 { pc = 95; continue }
                s0 = l0
                try layoutMessage(s0)
                pc = 99; continue
            case 95:
                s0 = l0
                try layoutChoiceMenu(s0)
                pc = 99; continue
            case 99:
                s0 = globals[219]
                if s0 == 0 { pc = 141; continue }
                s0 = globals[188]
                s1 = globals[190]
                s2 = globals[251]
                s3 = globals[219]
                s4 = 0
                s3 = try element(s3, s4)
                s2 = try element(s2, s3)
                s3 = 2
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[199] = s0
                s0 = globals[189]
                s1 = globals[192]
                s0 = narrow32(s0 &+ s1)
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                globals[200] = s0
                pc = 141; continue
            case 141:
                s0 = globals[188]
                s1 = globals[190]
                s2 = globals[220]
                s2 = try object(s2).data.count
                s3 = globals[234]
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[201] = s0
                s0 = globals[189]
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = globals[192]
                s2 = globals[235]
                s1 = narrow32(s1 &- s2)
                s2 = 1
                s1 = narrow32(s1 &>> (s2 & 31))
                s0 = narrow32(s0 &+ s1)
                globals[202] = s0
                s0 = globals[212]
                if s0 == 0 { pc = 221; continue }
                s0 = globals[198]
                s1 = globals[251]
                s2 = 44
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s2 = 2
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                globals[209] = s0
                s0 = globals[188]
                s1 = globals[190]
                s0 = narrow32(s0 &+ s1)
                s1 = globals[211]
                s0 = narrow32(s0 &- s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[210] = s0
                pc = 221; continue
            case 221:
                s0 = 1
                globals[208] = s0
                s0 = 1
                globals[213] = s0
                s0 = globals[100]
                globals[214] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func layoutMessage(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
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
                s1 = 4
                s0 = narrow32(s0 &- s1)
                s1 = 5
                s0 = narrow32(s0 &- s1)
                s1 = 5
                s0 = narrow32(s0 &- s1)
                s1 = globals[234]
                s0 = narrow32(s0 / (try divisor(s1)))
                l1 = s0
                s0 = try messageColumnCount()
                l2 = s0
                s0 = globals[190]
                globals[197] = s0
                s0 = globals[229]
                s0 = try object(s0).data.count
                s1 = l1
                s2 = l2
                s1 = narrow32(s1 &* s2)
                if s0 <= s1 { pc = 39; continue }
                s0 = l1
                globals[197] = s0
                pc = 118; continue
            case 39:
                s0 = 1
                globals[204] = s0
                pc = 43; continue
            case 43:
                s0 = globals[197]
                s1 = l1
                if s0 <= s1 { pc = 54; continue }
                s0 = l1
                globals[197] = s0
                pc = 54; continue
            case 54:
                s0 = globals[204]
                s1 = l2
                if s0 <= s1 { pc = 65; continue }
                s0 = l2
                globals[204] = s0
                pc = 65; continue
            case 65:
                s0 = globals[229]
                s0 = try object(s0).data.count
                s1 = globals[197]
                s2 = globals[204]
                s1 = narrow32(s1 &* s2)
                if s0 > s1 { pc = 82; continue }
                pc = 118; continue
            case 82:
                s0 = globals[197]
                s1 = l1
                if s0 != s1 { pc = 99; continue }
                s0 = globals[204]
                s1 = l2
                if s0 != s1 { pc = 99; continue }
                pc = 118; continue
            case 99:
                s0 = globals[197]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[197] = s0
                s0 = globals[204]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[204] = s0
                pc = 43; continue
            case 118:
                s0 = globals[229]
                s1 = globals[197]
                s0 = try wrappedLineCount(s0, s1)
                globals[205] = s0
                s0 = globals[197]
                s1 = globals[234]
                s0 = narrow32(s0 &* s1)
                globals[196] = s0
                s0 = globals[205]
                s1 = l2
                if s0 <= s1 { pc = 189; continue }
                s0 = l2
                globals[204] = s0
                s0 = globals[196]
                s1 = globals[211]
                s0 = narrow32(s0 &- s1)
                globals[196] = s0
                s0 = globals[196]
                s0 = try characterCountForWidth(s0)
                globals[197] = s0
                s0 = globals[229]
                s1 = globals[197]
                s0 = try wrappedLineCount(s0, s1)
                globals[205] = s0
                s0 = 1
                globals[212] = s0
                pc = 199; continue
            case 189:
                s0 = globals[205]
                globals[204] = s0
                s0 = 0
                globals[212] = s0
                pc = 199; continue
            case 199:
                s0 = globals[212]
                if s0 == 0 { pc = 211; continue }
                s0 = globals[211]
                pc = 212; continue
            case 211:
                s0 = 0
                pc = 212; continue
            case 212:
                l3 = s0
                s0 = globals[196]
                s1 = l3
                s0 = narrow32(s0 &+ s1)
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                s1 = 5
                s0 = narrow32(s0 &+ s1)
                s1 = 5
                s0 = narrow32(s0 &+ s1)
                s1 = l0
                s0 = min(s0, s1)
                globals[190] = s0
                s0 = globals[204]
                s1 = globals[203]
                s0 = narrow32(s0 &* s1)
                globals[198] = s0
                s0 = globals[192]
                s1 = globals[198]
                s0 = narrow32(s0 &+ s1)
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = try menuIconHeight()
                s0 = narrow32(s0 &+ s1)
                globals[191] = s0
                try centerMenu()
                return
            default: throw Fault.game
            }
        }
    }

    func layoutChoiceMenu(_ a0: Int) throws {
        let l0 = a0
        var l1 = 0
        var l2 = 0
        var l3 = 0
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
                s0 = try usesExpandedTouchRegions()
                if s0 == 0 { pc = 20; continue }
                s0 = globals[0]
                s0 = try supportsTouchInput(s0)
                if s0 == 0 { pc = 20; continue }
                s0 = 18
                globals[185] = s0
                pc = 20; continue
            case 20:
                s0 = globals[203]
                s1 = globals[233]
                if s1 == 0 { pc = 33; continue }
                s1 = 1
                pc = 36; continue
            case 33:
                s1 = globals[185]
                pc = 36; continue
            case 36:
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[203] = s0
                s0 = globals[222]
                s0 = try object(s0).data.count
                s0 = try array(s0, "array")
                globals[224] = s0
                s0 = 0
                l1 = s0
                s0 = globals[227]
                if s0 == 0 { pc = 69; continue }
                s0 = globals[251]
                s1 = 6
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                pc = 69; continue
            case 69:
                s0 = globals[228]
                if s0 == 0 { pc = 98; continue }
                s0 = l1
                s1 = globals[251]
                s2 = globals[228]
                s3 = globals[228]
                s3 = try object(s3).data.count
                s4 = 1
                s3 = narrow32(s3 &- s4)
                s2 = try element(s2, s3)
                s3 = 0
                s2 = try element(s2, s3)
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = 4
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                l1 = s0
                pc = 98; continue
            case 98:
                s0 = l1
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                s1 = 5
                s0 = narrow32(s0 &+ s1)
                s1 = 5
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l2 = s1
                s0 = try characterCountForWidth(s0)
                s1 = s0
                l3 = s1
                s1 = globals[234]
                s0 = narrow32(s0 &* s1)
                l2 = s0
                s0 = globals[190]
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                globals[190] = s0
                s0 = 0
                l4 = s0
                pc = 128; continue
            case 128:
                s0 = l4
                s1 = globals[222]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 162; continue }
                s0 = globals[190]
                s1 = l4
                s1 = try choiceMenuLabel(s1)
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = l3
                s1 = narrow32(s1 &+ s2)
                s0 = max(s0, s1)
                globals[190] = s0
                l4 = narrow32(l4 &+ (1))
                pc = 128; continue
            case 162:
                s0 = globals[190]
                s1 = globals[234]
                s0 = narrow32(s0 &* s1)
                s1 = l0
                s0 = min(s0, s1)
                globals[190] = s0
                s0 = globals[190]
                s1 = l2
                s0 = narrow32(s0 &- s1)
                s0 = try measureChoiceMenu(s0)
                globals[205] = s0
                s0 = try messageColumnCount()
                s1 = s0
                l4 = s1
                s1 = globals[205]
                if s0 < s1 { pc = 211; continue }
                s0 = globals[205]
                l4 = s0
                s0 = 0
                globals[212] = s0
                pc = 233; continue
            case 211:
                s0 = 1
                globals[212] = s0
                s0 = globals[190]
                s1 = l2
                s0 = narrow32(s0 &- s1)
                s0 = try measureChoiceMenu(s0)
                globals[205] = s0
                s0 = globals[234]
                s0 = narrow32(0 &- s0)
                globals[196] = s0
                pc = 233; continue
            case 233:
                s0 = globals[222]
                s0 = try object(s0).data.count
                globals[205] = s0
                s0 = l4
                s1 = globals[203]
                s0 = narrow32(s0 &* s1)
                s1 = globals[192]
                s0 = narrow32(s0 &+ s1)
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = try menuIconHeight()
                s0 = narrow32(s0 &+ s1)
                globals[191] = s0
                try centerMenu()
                s0 = globals[194]
                s1 = l1
                s0 = narrow32(s0 &+ s1)
                globals[194] = s0
                s0 = try messageColumnCount()
                globals[204] = s0
                s0 = globals[196]
                s1 = globals[190]
                s2 = l2
                s1 = narrow32(s1 &- s2)
                s0 = narrow32(s0 &+ s1)
                globals[196] = s0
                s0 = globals[196]
                s0 = try characterCountForWidth(s0)
                globals[197] = s0
                s0 = globals[204]
                s1 = globals[203]
                s0 = narrow32(s0 &* s1)
                globals[198] = s0
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func measureChoiceMenu(_ a0: Int) throws -> Int {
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = 0
                l1 = s0
                s0 = l0
                s0 = try characterCountForWidth(s0)
                l2 = s0
                s0 = 0
                l3 = s0
                pc = 9; continue
            case 9:
                s0 = l3
                s1 = globals[222]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 128; continue }
                s0 = globals[224]
                s1 = l3
                s2 = l3
                s2 = try choiceMenuLabel(s2)
                s3 = l2
                s2 = try wrappedLineCount(s2, s3)
                try store(s0, s1, s2)
                s0 = globals[228]
                if s0 == 0 { pc = 113; continue }
                s0 = globals[228]
                s1 = l3
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 48; continue }
                s0 = 1
                pc = 61; continue
            case 48:
                s0 = globals[251]
                s1 = globals[228]
                s2 = l3
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                pc = 61; continue
            case 61:
                l4 = s0
                s0 = 0
                l5 = s0
                pc = 66; continue
            case 66:
                s0 = l4
                s1 = globals[203]
                if s0 <= s1 { pc = 88; continue }
                s0 = l4
                s1 = globals[203]
                s0 = narrow32(s0 &- s1)
                l4 = s0
                l5 = narrow32(l5 &+ (1))
                pc = 66; continue
            case 88:
                s0 = l4
                if s0 <= 0 { pc = 96; continue }
                l5 = narrow32(l5 &+ (1))
                pc = 96; continue
            case 96:
                s0 = globals[224]
                s1 = l3
                s0 = try element(s0, s1)
                s1 = l5
                if s0 >= s1 { pc = 113; continue }
                s0 = globals[224]
                s1 = l3
                s2 = l5
                try store(s0, s1, s2)
                pc = 113; continue
            case 113:
                s0 = l1
                s1 = globals[224]
                s2 = l3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                l1 = s0
                l3 = narrow32(l3 &+ (1))
                pc = 9; continue
            case 128:
                s0 = l1
                return s0
            default: throw Fault.game
            }
        }
    }

    func centerMenu() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[16]
                s1 = globals[190]
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                globals[188] = s0
                s0 = globals[17]
                s1 = globals[217]
                s2 = 22
                if s1 != s2 { pc = 27; continue }
                s1 = 0
                pc = 32; continue
            case 27:
                s1 = globals[187]
                s2 = 5
                s1 = narrow32(s1 &- s2)
                pc = 32; continue
            case 32:
                s0 = narrow32(s0 &- s1)
                s1 = globals[191]
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                globals[189] = s0
                s0 = globals[188]
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = 5
                s0 = narrow32(s0 &+ s1)
                globals[194] = s0
                s0 = globals[189]
                s1 = 2
                s0 = narrow32(s0 &+ s1)
                s1 = globals[192]
                s0 = narrow32(s0 &+ s1)
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                s1 = try menuIconHeight()
                s0 = narrow32(s0 &+ s1)
                globals[195] = s0
                return
            default: throw Fault.game
            }
        }
    }

    @discardableResult func messageColumnCount() throws -> Int {
        var l0 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        s0 = globals[193]
        s1 = 4
        s0 = narrow32(s0 &- s1)
        s1 = globals[192]
        s0 = narrow32(s0 &- s1)
        s1 = 3
        s0 = narrow32(s0 &- s1)
        s1 = 2
        s0 = narrow32(s0 &- s1)
        s1 = try menuIconHeight()
        s0 = narrow32(s0 &- s1)
        s1 = s0
        l0 = s1
        s1 = globals[203]
        s0 = narrow32(s0 / (try divisor(s1)))
        s1 = l0
        s2 = globals[203]
        s1 = try roundsUpForLayout(s1, s2)
        s0 = narrow32(s0 &+ s1)
        return s0
    }

    @discardableResult func menuIconHeight() throws -> Int {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[219]
                if s0 == 0 { pc = 20; continue }
                s0 = globals[251]
                s1 = globals[219]
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try element(s0, s1)
                s1 = 3
                s0 = try element(s0, s1)
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                return s0
            case 20:
                s0 = 0
                return s0
            default: throw Fault.game
            }
        }
    }

    @discardableResult func choiceMenuLabel(_ a0: Int) throws -> Int {
        let l0 = a0
        var l1 = 0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[223]
                if s0 == 0 { pc = 23; continue }
                s0 = globals[222]
                s1 = l0
                s0 = try element(s0, s1)
                s1 = globals[223]
                s2 = l0
                s1 = try element(s1, s2)
                s0 = try formatLocalizedGlyphs(s0, s1)
                l1 = s0
                pc = 32; continue
            case 23:
                s0 = globals[222]
                s1 = l0
                s0 = try element(s0, s1)
                s0 = try localizedGlyphs(s0)
                l1 = s0
                pc = 32; continue
            case 32:
                s0 = l1
                return s0
            default: throw Fault.game
            }
        }
    }

    func drawMenuFrame(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int, _ a5: Int, _ a6: Int, _ a7: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        let l3 = a3
        let l4 = a4
        let l5 = a5
        let l6 = a6
        let l7 = a7
        var l8 = 0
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
                s0 = l7
                if s0 == 0 { pc = 9; continue }
                s0 = l0
                try drawTiledBackground(s0)
                pc = 9; continue
            case 9:
                s0 = l0
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s1 = 0
                try setColor(s0, rgb: s1)
                s0 = 1
                l8 = s0
                pc = 29; continue
            case 29:
                s0 = l8
                s1 = 3
                if s0 >= s1 { pc = 70; continue }
                s0 = l0
                s1 = l1
                s2 = 2
                s1 = narrow32(s1 &+ s2)
                s2 = l8
                s1 = narrow32(s1 &+ s2)
                s2 = l2
                s3 = 2
                s2 = narrow32(s2 &+ s3)
                s3 = l8
                s2 = narrow32(s2 &+ s3)
                s3 = l3
                s4 = l8
                s5 = 1
                s4 = narrow32(s4 &<< (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = l4
                s5 = l8
                s6 = 1
                s5 = narrow32(s5 &<< (s6 & 31))
                s4 = narrow32(s4 &- s5)
                try drawRect(s0, x: s1, y: s2, width: s3, height: s4)
                l8 = narrow32(l8 &+ (1))
                pc = 29; continue
            case 70:
                s0 = l0
                s1 = 0
                try setStrokeStyle(s0, style: s1)
                s0 = l0
                s1 = l1
                s2 = l2
                s3 = l3
                s4 = l4
                s5 = 1
                s6 = l5
                if s6 <= 0 { pc = 92; continue }
                s6 = 9211020
                pc = 94; continue
            case 92:
                s6 = 11446175
                pc = 94; continue
            case 94:
                try drawPanel(s0, s1, s2, s3, s4, s5, s6)
                s0 = l5
                if s0 <= 0 { pc = 130; continue }
                s0 = l0
                s1 = l1
                s2 = l5
                s1 = narrow32(s1 &+ s2)
                s2 = l2
                s3 = l5
                s2 = narrow32(s2 &+ s3)
                s3 = l3
                s4 = l5
                s5 = 1
                s4 = narrow32(s4 &<< (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = l4
                s5 = l5
                s6 = 1
                s5 = narrow32(s5 &<< (s6 & 31))
                s4 = narrow32(s4 &- s5)
                s5 = 0
                s6 = 11446175
                try drawPanel(s0, s1, s2, s3, s4, s5, s6)
                pc = 130; continue
            case 130:
                s0 = l0
                s1 = l1
                s2 = l5
                s1 = narrow32(s1 &+ s2)
                s2 = l2
                s3 = l5
                s2 = narrow32(s2 &+ s3)
                s3 = l3
                s4 = l5
                s5 = 1
                s4 = narrow32(s4 &<< (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = l6
                s5 = 0
                s6 = 6518395
                try drawPanel(s0, s1, s2, s3, s4, s5, s6)
                s0 = l0
                s1 = 45
                s2 = 0
                s3 = l1
                s4 = l5
                s3 = narrow32(s3 &+ s4)
                s4 = 2
                s3 = narrow32(s3 &+ s4)
                s4 = l2
                s5 = l5
                s4 = narrow32(s4 &+ s5)
                s5 = 2
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 45
                s2 = 0
                s3 = l1
                s4 = l5
                s3 = narrow32(s3 &+ s4)
                s4 = l3
                s3 = narrow32(s3 &+ s4)
                s4 = l5
                s5 = 1
                s4 = narrow32(s4 &<< (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = 2
                s3 = narrow32(s3 &- s4)
                s4 = globals[251]
                s5 = 45
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &- s4)
                s4 = l2
                s5 = l5
                s4 = narrow32(s4 &+ s5)
                s5 = 2
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                return
            default: throw Fault.game
            }
        }
    }

    func drawTiledBackground(_ a0: Int) throws {
        let l0 = a0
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
                s0 = 0
                l1 = s0
                pc = 2; continue
            case 2:
                s0 = l1
                s1 = globals[20]
                s2 = 2
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 49; continue }
                s0 = 0
                l2 = s0
                pc = 13; continue
            case 13:
                s0 = l2
                s1 = globals[21]
                s2 = 2
                s1 = narrow32(s1 &+ s2)
                if s0 >= s1 { pc = 43; continue }
                s0 = l0
                s1 = 19
                s2 = 0
                s3 = l1
                s4 = 48
                s3 = narrow32(s3 &* s4)
                s4 = l2
                s5 = 48
                s4 = narrow32(s4 &* s5)
                try drawSprite(s0, s1, s2, s3, s4)
                l2 = narrow32(l2 &+ (1))
                pc = 13; continue
            case 43:
                l1 = narrow32(l1 &+ (1))
                pc = 2; continue
            case 49:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMenu(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var l2 = 0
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
                l2 = s0
                s0 = globals[208]
                if s0 != 0 { pc = 9; continue }
                return
            case 9:
                s0 = 1
                globals[100] = s0
                s0 = globals[213]
                if s0 == 0 { pc = 151; continue }
                s0 = globals[99]
                if s0 != 0 { pc = 37; continue }
                s0 = 25
                globals[165] = s0
                s0 = globals[215]
                s1 = l0
                try drawSceneBackdrop(s0, s1)
                pc = 37; continue
            case 37:
                s0 = l0
                s1 = 0
                try setColor(s0, rgb: s1)
                s0 = globals[232]
                if s0 != 0 { pc = 136; continue }
                s0 = l0
                s1 = globals[188]
                s2 = globals[189]
                s3 = globals[190]
                s4 = globals[191]
                s5 = 2
                s6 = globals[192]
                s7 = 1
                try drawMenuFrame(s0, s1, s2, s3, s4, s5, s6, s7)
                s0 = l0
                s1 = globals[220]
                s2 = globals[201]
                s3 = globals[202]
                try drawGlyphs(s0, s1, s2, s3)
                s0 = globals[219]
                if s0 == 0 { pc = 136; continue }
                s0 = globals[219]
                s0 = try object(s0).data.count
                s1 = 3
                if s0 != s1 { pc = 116; continue }
                s0 = l0
                s1 = globals[219]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = globals[219]
                s3 = 2
                s2 = try element(s2, s3)
                s3 = globals[199]
                s4 = globals[200]
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 116; continue
            case 116:
                s0 = l0
                s1 = globals[219]
                s2 = 0
                s1 = try element(s1, s2)
                s2 = globals[219]
                s3 = 1
                s2 = try element(s2, s3)
                s3 = globals[199]
                s4 = globals[200]
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 136; continue
            case 136:
                s0 = globals[217]
                s1 = 22
                if s0 == s1 { pc = 146; continue }
                s0 = 1
                l2 = s0
                pc = 146; continue
            case 146:
                s0 = l0
                s1 = 0
                try setColor(s0, rgb: s1)
                pc = 151; continue
            case 151:
                s0 = globals[216]
                if s0 != 0 { pc = 165; continue }
                s0 = l0
                s1 = l1
                try drawMessagePanel(s0, s1)
                pc = 170; continue
            case 165:
                s0 = l0
                s1 = l1
                try drawChoiceMenu(s0, s1)
                pc = 170; continue
            case 170:
                s0 = l2
                if s0 == 0 { pc = 178; continue }
                s0 = l0
                try drawSoftKeys(s0)
                pc = 178; continue
            case 178:
                s0 = globals[214]
                if s0 == 0 { pc = 192; continue }
                s0 = 1
                globals[213] = s0
                s0 = 0
                globals[214] = s0
                pc = 192; continue
            case 192:
                s0 = 0
                globals[100] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func drawMessagePanel(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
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
                s0 = globals[213]
                if s0 == 0 { pc = 67; continue }
                s0 = l0
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = globals[212]
                if s0 == 0 { pc = 34; continue }
                s0 = l0
                s1 = globals[204]
                s2 = globals[206]
                try drawMenuIcon(s0, s1, s2)
                pc = 34; continue
            case 34:
                s0 = l0
                s1 = globals[229]
                s2 = globals[206]
                s3 = globals[194]
                s4 = globals[195]
                s5 = globals[197]
                s6 = globals[204]
                s7 = globals[203]
                try drawWrappedText(s0, s1, s2, s3, s4, s5, s6, s7)
                s0 = 0
                globals[213] = s0
                return
            case 67:
                s0 = l1
                s1 = globals[27]
                s2 = 0
                s3 = 0
                s4 = 0
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = globals[212]
                if s0 == 0 { pc = 93; continue }
                s0 = l1
                s1 = globals[204]
                s2 = globals[206]
                try drawMenuSelection(s0, s1, s2)
                pc = 93; continue
            case 93:
                return
            default: throw Fault.game
            }
        }
    }

    func drawChoiceMenu(_ a0: Int, _ a1: Int) throws {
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
        var s6 = 0
        var s7 = 0
        var s8 = 0
        var pc = 0
        while true {
            do {
            switch pc {
            case 0:
                s0 = globals[213]
                if s0 == 0 { pc = 690; continue }
                s0 = l0
                s1 = 0
                s2 = 0
                s3 = globals[16]
                s4 = globals[17]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = 0
                l2 = s0
                s0 = globals[222]
                s0 = try object(s0).data.count
                l3 = s0
                s0 = globals[212]
                if s0 == 0 { pc = 201; continue }
                s0 = 0
                l4 = s0
                s0 = 0
                l5 = s0
                pc = 37; continue
            case 37:
                s0 = l5
                s1 = globals[206]
                if s0 > s1 { pc = 62; continue }
                s0 = l4
                s1 = globals[224]
                s2 = l5
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                l5 = narrow32(l5 &+ (1))
                pc = 37; continue
            case 62:
                s0 = 0
                l5 = s0
                s0 = l4
                s1 = globals[204]
                if s0 <= s1 { pc = 118; continue }
                s0 = 0
                l6 = s0
                pc = 76; continue
            case 76:
                s0 = l6
                s1 = globals[206]
                if s0 > s1 { pc = 118; continue }
                s0 = l4
                s1 = l5
                s0 = narrow32(s0 &- s1)
                s1 = globals[204]
                if s0 > s1 { pc = 101; continue }
                s0 = l6
                l2 = s0
                pc = 118; continue
            case 101:
                s0 = l5
                s1 = globals[224]
                s2 = l6
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l5 = s0
                l6 = narrow32(l6 &+ (1))
                pc = 76; continue
            case 118:
                s0 = 0
                l5 = s0
                s0 = l2
                l6 = s0
                pc = 124; continue
            case 124:
                s0 = l6
                s1 = globals[222]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 163; continue }
                s0 = l5
                s1 = globals[224]
                s2 = l6
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l5 = s1
                s1 = globals[204]
                if s0 <= s1 { pc = 157; continue }
                s0 = l6
                l3 = s0
                pc = 163; continue
            case 157:
                l6 = narrow32(l6 &+ (1))
                pc = 124; continue
            case 163:
                s0 = l3
                s1 = l2
                s0 = narrow32(s0 &- s1)
                globals[207] = s0
                s0 = globals[217]
                s1 = 22
                if s0 == s1 { pc = 185; continue }
                s0 = l0
                s1 = globals[207]
                s2 = l2
                try drawMenuIcon(s0, s1, s2)
                pc = 185; continue
            case 185:
                s0 = l0
                s1 = globals[188]
                s2 = globals[189]
                s3 = globals[190]
                s4 = globals[191]
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                pc = 201; continue
            case 201:
                s0 = globals[195]
                l4 = s0
                s0 = 0
                globals[225] = s0
                s0 = l2
                l5 = s0
                pc = 213; continue
            case 213:
                s0 = l5
                s1 = l3
                if s0 >= s1 { pc = 632; continue }
                s0 = globals[228]
                if s0 == 0 { pc = 321; continue }
                s0 = 0
                l6 = s0
                s0 = globals[227]
                if s0 == 0 { pc = 249; continue }
                s0 = 0
                s1 = globals[251]
                s2 = 6
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s2 = 3
                s1 = narrow32(s1 &+ s2)
                s0 = narrow32(s0 &+ s1)
                s0 = narrow16(s0)
                l6 = s0
                pc = 249; continue
            case 249:
                s0 = globals[228]
                s1 = l5
                s0 = try element(s0, s1)
                if s0 == 0 { pc = 321; continue }
                s0 = globals[233]
                if s0 == 0 { pc = 291; continue }
                s0 = l0
                s1 = globals[228]
                s2 = l5
                s1 = try element(s1, s2)
                s2 = 1
                s1 = try element(s1, s2)
                s2 = 1
                s3 = globals[188]
                s4 = 5
                s3 = narrow32(s3 &+ s4)
                s4 = l6
                s3 = narrow32(s3 &+ s4)
                s4 = l4
                s5 = 0
                try drawMapObjectMarker(s0, s1, s2, s3, s4, s5)
                pc = 321; continue
            case 291:
                s0 = l0
                s1 = globals[228]
                s2 = l5
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s2 = globals[228]
                s3 = l5
                s2 = try element(s2, s3)
                s3 = 1
                s2 = try element(s2, s3)
                s3 = globals[188]
                s4 = 5
                s3 = narrow32(s3 &+ s4)
                s4 = l6
                s3 = narrow32(s3 &+ s4)
                s4 = l4
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 321; continue
            case 321:
                s0 = globals[227]
                if s0 == 0 { pc = 357; continue }
                s0 = l0
                s1 = 6
                s2 = globals[226]
                s3 = l5
                s2 = try element(s2, s3)
                if s2 == 0 { pc = 343; continue }
                s2 = 1
                pc = 344; continue
            case 343:
                s2 = 0
                pc = 344; continue
            case 344:
                s2 = narrow8(s2)
                s3 = globals[188]
                s4 = 5
                s3 = narrow32(s3 &+ s4)
                s4 = l4
                s5 = 1
                s4 = narrow32(s4 &+ s5)
                try drawSprite(s0, s1, s2, s3, s4)
                pc = 357; continue
            case 357:
                s0 = l5
                s1 = globals[206]
                if s0 >= s1 { pc = 378; continue }
                s0 = globals[225]
                s1 = globals[224]
                s2 = l5
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                globals[225] = s0
                pc = 378; continue
            case 378:
                s0 = globals[223]
                if s0 != 0 { pc = 398; continue }
                s0 = globals[222]
                s1 = l5
                s0 = try element(s0, s1)
                s0 = try localizedGlyphs(s0)
                l6 = s0
                pc = 415; continue
            case 398:
                s0 = globals[222]
                s1 = l5
                s0 = try element(s0, s1)
                s1 = globals[223]
                s2 = l5
                s1 = try element(s1, s2)
                s0 = try formatLocalizedGlyphs(s0, s1)
                l6 = s0
                pc = 415; continue
            case 415:
                s0 = 0
                l7 = s0
                s0 = globals[216]
                s1 = 2
                if s0 == s1 { pc = 449; continue }
                s0 = l6
                s0 = try object(s0).data.count
                s1 = globals[197]
                if s0 >= s1 { pc = 449; continue }
                s0 = globals[196]
                s1 = l6
                s1 = try object(s1).data.count
                s2 = globals[234]
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &- s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                l7 = s0
                pc = 449; continue
            case 449:
                s0 = globals[228]
                if s0 == 0 { pc = 489; continue }
                s0 = globals[228]
                s1 = l5
                s0 = try element(s0, s1)
                if s0 != 0 { pc = 489; continue }
                s0 = globals[251]
                s1 = globals[228]
                s2 = globals[228]
                s2 = try object(s2).data.count
                s3 = 1
                s2 = narrow32(s2 &- s3)
                s1 = try element(s1, s2)
                s2 = 0
                s1 = try element(s1, s2)
                s0 = try element(s0, s1)
                s1 = 2
                s0 = try element(s0, s1)
                s1 = 4
                s0 = narrow32(s0 &+ s1)
                s1 = 1
                s0 = narrow32(s0 &>> (s1 & 31))
                s0 = narrow32(0 &- s0)
                l7 = s0
                pc = 489; continue
            case 489:
                s0 = globals[233]
                if s0 == 0 { pc = 557; continue }
                s0 = l5
                if s0 <= 0 { pc = 557; continue }
                s0 = l0
                s1 = 4342338
                try setColor(s0, rgb: s1)
                s0 = l0
                s1 = 1
                try setStrokeStyle(s0, style: s1)
                s0 = l0
                s1 = globals[194]
                s2 = l4
                s3 = 2
                s2 = narrow32(s2 &- s3)
                s3 = globals[196]
                s4 = 2
                s3 = narrow32(s3 &- s4)
                s4 = 1
                try setClip(s0, x: s1, y: s2, width: s3, height: s4)
                s0 = l0
                s1 = globals[194]
                s2 = l4
                s3 = 2
                s2 = narrow32(s2 &- s3)
                s3 = globals[194]
                s4 = globals[196]
                s3 = narrow32(s3 &+ s4)
                s4 = 2
                s3 = narrow32(s3 &- s4)
                s4 = l4
                s5 = 2
                s4 = narrow32(s4 &- s5)
                try drawLine(s0, fromX: s1, y: s2, toX: s3, y: s4)
                s0 = l0
                s1 = 0
                try setStrokeStyle(s0, style: s1)
                pc = 557; continue
            case 557:
                s0 = globals[224]
                s1 = l5
                s0 = try element(s0, s1)
                s1 = 1
                if s0 != s1 { pc = 584; continue }
                s0 = l0
                s1 = l6
                s2 = globals[194]
                s3 = l7
                s2 = narrow32(s2 &+ s3)
                s3 = l4
                try drawGlyphs(s0, s1, s2, s3)
                pc = 611; continue
            case 584:
                s0 = l0
                s1 = l6
                s2 = 0
                s3 = globals[194]
                s4 = l7
                s3 = narrow32(s3 &+ s4)
                s4 = l4
                s5 = globals[197]
                s6 = globals[224]
                s7 = l5
                s6 = try element(s6, s7)
                s7 = globals[203]
                try drawWrappedText(s0, s1, s2, s3, s4, s5, s6, s7)
                pc = 611; continue
            case 611:
                s0 = l4
                s1 = globals[203]
                s2 = globals[224]
                s3 = l5
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &* s2)
                s0 = narrow32(s0 &+ s1)
                l4 = s0
                l5 = narrow32(l5 &+ (1))
                pc = 213; continue
            case 632:
                s0 = globals[215]
                s0 = try supportsTouchInput(s0)
                if s0 == 0 { pc = 682; continue }
                s0 = globals[194]
                s1 = 2
                s0 = narrow32(s0 &- s1)
                s1 = globals[195]
                s2 = globals[203]
                s3 = globals[225]
                s2 = narrow32(s2 &* s3)
                s1 = narrow32(s1 &+ s2)
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s2 = globals[196]
                s3 = globals[234]
                s2 = narrow32(s2 &* s3)
                s3 = 3
                s2 = narrow32(s2 &+ s3)
                s3 = globals[203]
                s4 = globals[224]
                s5 = globals[206]
                s4 = try element(s4, s5)
                s3 = narrow32(s3 &* s4)
                try layoutMenuTouchRegions(s0, s1, s2, s3)
                pc = 682; continue
            case 682:
                s0 = 0
                globals[213] = s0
                return
            case 690:
                s0 = l1
                s1 = globals[27]
                s2 = 0
                s3 = 0
                s4 = 0
                try drawImage(s0, image: s1, x: s2, y: s3, anchor: s4)
                s0 = globals[212]
                if s0 == 0 { pc = 731; continue }
                s0 = globals[196]
                l2 = s0
                s0 = globals[217]
                s1 = 22
                if s0 == s1 { pc = 737; continue }
                s0 = l1
                s1 = globals[207]
                s2 = globals[206]
                try drawMenuSelection(s0, s1, s2)
                pc = 737; continue
            case 731:
                s0 = globals[196]
                s1 = 3
                s0 = narrow32(s0 &+ s1)
                l2 = s0
                pc = 737; continue
            case 737:
                s0 = globals[217]
                s1 = 22
                if s0 != s1 { pc = 836; continue }
                s0 = l1
                s1 = 16
                s2 = 0
                s3 = globals[194]
                s4 = globals[251]
                s5 = 16
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &<< (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = 12
                s5 = globals[92]
                s4 = narrow32(s4 &- s5)
                s4 = absolute32(s4)
                s3 = narrow32(s3 &+ s4)
                s4 = globals[195]
                s5 = globals[203]
                s6 = globals[225]
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                s5 = 2
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l1
                s1 = 16
                s2 = 0
                s3 = globals[194]
                s4 = globals[251]
                s5 = 16
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = l2
                s3 = narrow32(s3 &+ s4)
                s4 = 12
                s5 = globals[92]
                s4 = narrow32(s4 &- s5)
                s4 = absolute32(s4)
                s3 = narrow32(s3 &- s4)
                s4 = globals[195]
                s5 = globals[203]
                s6 = globals[225]
                s5 = narrow32(s5 &* s6)
                s4 = narrow32(s4 &+ s5)
                s5 = 2
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                return
            case 836:
                s0 = globals[233]
                if s0 != 0 { pc = 924; continue }
                s0 = 0
                l3 = s0
                s0 = globals[216]
                if s0 != 0 { pc = 856; continue }
                s0 = globals[212]
                if s0 != 0 { pc = 862; continue }
                pc = 856; continue
            case 856:
                s0 = globals[216]
                if s0 == 0 { pc = 884; continue }
                pc = 862; continue
            case 862:
                s0 = 65793
                s1 = 12
                s2 = globals[92]
                s1 = narrow32(s1 &- s2)
                s1 = absolute32(s1)
                s2 = 1
                s1 = narrow32(s1 &<< (s2 & 31))
                s2 = 255
                s1 = narrow32(s1 &* s2)
                s2 = 24
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &* s1)
                l3 = s0
                pc = 884; continue
            case 884:
                s0 = l1
                s1 = globals[194]
                s2 = 2
                s1 = narrow32(s1 &- s2)
                s2 = globals[195]
                s3 = globals[203]
                s4 = globals[225]
                s3 = narrow32(s3 &* s4)
                s2 = narrow32(s2 &+ s3)
                s3 = 2
                s2 = narrow32(s2 &- s3)
                s3 = l2
                s4 = globals[203]
                s5 = globals[224]
                s6 = globals[206]
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &* s5)
                s5 = 1
                s6 = -1
                s7 = l3
                s8 = l3
                try drawStyledPanel(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                pc = 922; continue
            case 922:
                return
            case 923:
                pc = 924; continue
            case 924:
                return
            default: throw Fault.game
            }
            } catch {
                s0 = 0
                if pc >= 884 && pc < 922 { pc = 923; continue }
                throw error
            }
        }
    }

    func drawSoftKeys(_ a0: Int) throws {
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
                s0 = globals[88]
                if s0 != 0 { pc = 121; continue }
                s0 = globals[17]
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                l1 = s0
                s0 = 0
                l2 = s0
                pc = 21; continue
            case 21:
                s0 = l2
                s1 = globals[16]
                if s0 >= s1 { pc = 51; continue }
                s0 = l0
                s1 = 9
                s2 = 0
                s3 = l2
                s4 = l1
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l2
                s1 = globals[251]
                s2 = 9
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l2 = s0
                pc = 21; continue
            case 51:
                s0 = 2
                s1 = 0
                s2 = 0
                s3 = 0
                s4 = 0
                try setTouchRegion(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 2
                s2 = l1
                s3 = globals[186]
                s2 = narrow32(s2 &+ s3)
                s3 = globals[221]
                s4 = 0
                s3 = try element(s3, s4)
                s4 = 126
                s3 = narrow32(s3 &- s4)
                s4 = 4
                try drawActionIcon(s0, s1, s2, s3, s4)
                s0 = globals[221]
                s0 = try object(s0).data.count
                s1 = 1
                if s0 <= s1 { pc = 120; continue }
                s0 = globals[16]
                s1 = globals[251]
                s2 = 38
                s1 = try element(s1, s2)
                s2 = 2
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &- s1)
                s1 = 2
                s0 = narrow32(s0 &- s1)
                l3 = s0
                s0 = l0
                s1 = l3
                s2 = l1
                s3 = globals[186]
                s2 = narrow32(s2 &+ s3)
                s3 = globals[221]
                s4 = 1
                s3 = try element(s3, s4)
                s4 = 126
                s3 = narrow32(s3 &- s4)
                s4 = 5
                try drawActionIcon(s0, s1, s2, s3, s4)
                pc = 120; continue
            case 120:
                return
            case 121:
                return
            default: throw Fault.game
            }
        }
    }

    func drawActionIcon(_ a0: Int, _ a1: Int, _ a2: Int, _ a3: Int, _ a4: Int) throws {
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
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = l0
                s1 = 38
                s2 = 0
                s3 = l1
                s4 = l2
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 39
                s2 = l3
                s2 = narrow8(s2)
                s3 = l1
                s4 = globals[251]
                s5 = 38
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = globals[251]
                s5 = 39
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = l2
                s5 = globals[251]
                s6 = 38
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &+ s5)
                s5 = globals[251]
                s6 = 39
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l4
                s1 = 4
                if s0 != s1 { pc = 100; continue }
                s0 = 4
                s1 = 0
                s2 = globals[167]
                s3 = globals[251]
                s4 = 9
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[166]
                s4 = 2
                s3 = narrow32(s3 &>> (s4 & 31))
                s4 = globals[251]
                s5 = 9
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                try setTouchRegion(s0, s1, s2, s3, s4)
                return
            case 100:
                s0 = l4
                s1 = 5
                if s0 != s1 { pc = 144; continue }
                s0 = 5
                s1 = globals[166]
                s2 = globals[166]
                s3 = 2
                s2 = narrow32(s2 &>> (s3 & 31))
                s1 = narrow32(s1 &- s2)
                s2 = globals[167]
                s3 = globals[251]
                s4 = 9
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[166]
                s4 = 2
                s3 = narrow32(s3 &>> (s4 & 31))
                s4 = globals[251]
                s5 = 9
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                try setTouchRegion(s0, s1, s2, s3, s4)
                pc = 144; continue
            case 144:
                return
            default: throw Fault.game
            }
        }
    }

    func drawMenuIcon(_ a0: Int, _ a1: Int, _ a2: Int) throws {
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
        var s4 = 0
        var s5 = 0
        var s6 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[195]
                s1 = globals[251]
                s2 = 44
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l3 = s0
                pc = 13; continue
            case 13:
                s0 = l3
                s1 = globals[195]
                s2 = globals[198]
                s1 = narrow32(s1 &+ s2)
                s2 = globals[251]
                s3 = 44
                s2 = try element(s2, s3)
                s3 = 3
                s2 = try element(s2, s3)
                s1 = narrow32(s1 &- s2)
                if s0 >= s1 { pc = 58; continue }
                s0 = l0
                s1 = 44
                s2 = 2
                s3 = globals[210]
                s4 = l3
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l3
                s1 = globals[251]
                s2 = 44
                s1 = try element(s1, s2)
                s2 = 3
                s1 = try element(s1, s2)
                s0 = narrow32(s0 &+ s1)
                l3 = s0
                pc = 13; continue
            case 58:
                s0 = l0
                s1 = 44
                s2 = 0
                s3 = globals[210]
                s4 = globals[195]
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = l0
                s1 = 44
                s2 = 1
                s3 = globals[210]
                s4 = globals[195]
                s5 = globals[198]
                s4 = narrow32(s4 &+ s5)
                s5 = globals[251]
                s6 = 44
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                s0 = 100
                s1 = l1
                s0 = narrow32(s0 &* s1)
                s1 = globals[205]
                s0 = narrow32(s0 / (try divisor(s1)))
                s1 = s0
                l3 = s1
                s1 = globals[209]
                s0 = narrow32(s0 &* s1)
                s1 = 100
                s0 = narrow32(s0 / (try divisor(s1)))
                s1 = 4
                s0 = max(s0, s1)
                l4 = s0
                s0 = 100
                s1 = l2
                s0 = narrow32(s0 &* s1)
                s1 = globals[205]
                s0 = narrow32(s0 / (try divisor(s1)))
                s1 = s0
                l3 = s1
                s1 = globals[209]
                s0 = narrow32(s0 &* s1)
                s1 = 100
                s0 = narrow32(s0 / (try divisor(s1)))
                l5 = s0
                s0 = globals[209]
                s1 = l4
                s0 = narrow32(s0 &- s1)
                s1 = l5
                s0 = min(s0, s1)
                l5 = s0
                s0 = globals[205]
                s1 = l2
                s0 = narrow32(s0 &- s1)
                s1 = l1
                if s0 > s1 { pc = 169; continue }
                s0 = globals[209]
                s1 = l4
                s0 = narrow32(s0 &- s1)
                l5 = s0
                pc = 169; continue
            case 169:
                s0 = l0
                s1 = globals[210]
                s2 = 1
                s1 = narrow32(s1 &+ s2)
                s2 = globals[195]
                s3 = globals[251]
                s4 = 44
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &+ s3)
                s3 = l5
                s2 = narrow32(s2 &+ s3)
                s3 = globals[211]
                s4 = 2
                s3 = narrow32(s3 &- s4)
                s4 = l4
                s5 = 1
                s6 = 6518395
                try drawPanel(s0, s1, s2, s3, s4, s5, s6)
                s0 = l0
                s1 = 45
                s2 = 0
                s3 = globals[210]
                s4 = 1
                s3 = narrow32(s3 &+ s4)
                s4 = globals[211]
                s5 = 2
                s4 = narrow32(s4 &- s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &+ s4)
                s4 = globals[251]
                s5 = 45
                s4 = try element(s4, s5)
                s5 = 2
                s4 = try element(s4, s5)
                s5 = 1
                s4 = narrow32(s4 &>> (s5 & 31))
                s3 = narrow32(s3 &- s4)
                s4 = globals[195]
                s5 = globals[251]
                s6 = 44
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s4 = narrow32(s4 &+ s5)
                s5 = l5
                s4 = narrow32(s4 &+ s5)
                s5 = l4
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &+ s5)
                s5 = globals[251]
                s6 = 45
                s5 = try element(s5, s6)
                s6 = 3
                s5 = try element(s5, s6)
                s6 = 1
                s5 = narrow32(s5 &>> (s6 & 31))
                s4 = narrow32(s4 &- s5)
                try drawSprite(s0, s1, s2, s3, s4)
                return
            default: throw Fault.game
            }
        }
    }

    func drawMenuSelection(_ a0: Int, _ a1: Int, _ a2: Int) throws {
        let l0 = a0
        let l1 = a1
        let l2 = a2
        var l3 = 0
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
                s0 = 0
                l3 = s0
                s0 = globals[216]
                if s0 != 0 { pc = 14; continue }
                s0 = globals[212]
                if s0 != 0 { pc = 20; continue }
                pc = 14; continue
            case 14:
                s0 = globals[216]
                if s0 == 0 { pc = 42; continue }
                pc = 20; continue
            case 20:
                s0 = 65793
                s1 = 12
                s2 = globals[92]
                s1 = narrow32(s1 &- s2)
                s1 = absolute32(s1)
                s2 = 1
                s1 = narrow32(s1 &<< (s2 & 31))
                s2 = 255
                s1 = narrow32(s1 &* s2)
                s2 = 24
                s1 = narrow32(s1 / (try divisor(s2)))
                s0 = narrow32(s0 &* s1)
                l3 = s0
                pc = 42; continue
            case 42:
                s0 = l2
                if s0 > 0 { pc = 58; continue }
                s0 = globals[216]
                if s0 == 0 { pc = 88; continue }
                s0 = globals[212]
                if s0 == 0 { pc = 88; continue }
                pc = 58; continue
            case 58:
                s0 = l0
                s1 = globals[210]
                s2 = globals[195]
                s3 = globals[251]
                s4 = 44
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = globals[251]
                s5 = 44
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                s5 = 1
                s6 = -1
                s7 = l3
                s8 = l3
                try drawStyledPanel(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                pc = 88; continue
            case 88:
                s0 = globals[205]
                s1 = l2
                s0 = narrow32(s0 &- s1)
                s1 = l1
                if s0 > s1 { pc = 109; continue }
                s0 = globals[216]
                if s0 == 0 { pc = 152; continue }
                s0 = globals[212]
                if s0 == 0 { pc = 152; continue }
                pc = 109; continue
            case 109:
                s0 = l0
                s1 = globals[210]
                s2 = globals[195]
                s3 = globals[198]
                s2 = narrow32(s2 &+ s3)
                s3 = globals[251]
                s4 = 44
                s3 = try element(s3, s4)
                s4 = 3
                s3 = try element(s3, s4)
                s2 = narrow32(s2 &- s3)
                s3 = globals[251]
                s4 = 44
                s3 = try element(s3, s4)
                s4 = 2
                s3 = try element(s3, s4)
                s4 = globals[251]
                s5 = 44
                s4 = try element(s4, s5)
                s5 = 3
                s4 = try element(s4, s5)
                s5 = 1
                s6 = -1
                s7 = l3
                s8 = l3
                try drawStyledPanel(s0, s1, s2, s3, s4, s5, s6, s7, s8)
                pc = 152; continue
            case 152:
                return
            default: throw Fault.game
            }
        }
    }

    func handleMenuKey() throws {
        var l0 = 0
        var s0 = 0
        var s1 = 0
        var pc = 0
        while true {
            switch pc {
            case 0:
                s0 = globals[126]
                s1 = 999999
                if s0 != s1 { pc = 9; continue }
                return
            case 9:
                s0 = globals[215]
                s1 = globals[126]
                s0 = actionForKey(s1)
                l0 = s0
                s0 = 1
                globals[93] = s0
                s0 = 1
                globals[213] = s0
                s0 = globals[100]
                globals[214] = s0
                s0 = globals[216]
                if s0 != 0 { pc = 46; continue }
                s0 = l0
                try handleMessageKey(s0)
                pc = 50; continue
            case 46:
                s0 = l0
                try handleChoiceMenuKey(s0)
                pc = 50; continue
            case 50:
                s0 = 999999
                globals[126] = s0
                return
            default: throw Fault.game
            }
        }
    }

    func handleMessageKey(_ a0: Int) throws {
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
                s0 = globals[231]
                s1 = globals[230]
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &- s2)
                if s0 < s1 { pc = 222; continue }
                s0 = globals[231]
                s1 = globals[230]
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &- s2)
                if s0 != s1 { pc = 66; continue }
                s0 = globals[126]
                s1 = 48
                if s0 < s1 { pc = 66; continue }
                s0 = globals[126]
                s1 = 50
                if s0 > s1 { pc = 66; continue }
                s0 = globals[230]
                s1 = globals[231]
                s2 = globals[126]
                s3 = 48
                s2 = narrow32(s2 &- s3)
                s2 = narrow8(s2)
                try store(s0, s1, narrow8(s2))
                s0 = globals[231]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[231] = s0
                pc = 249; continue
            case 66:
                s0 = globals[231]
                s1 = globals[230]
                s1 = try object(s1).data.count
                if s0 != s1 { pc = 133; continue }
                s0 = 0
                globals[231] = s0
                s0 = globals[126]
                s1 = s0
                l1 = s1
                s1 = 999999
                if s0 != s1 { pc = 93; continue }
                s0 = 53
                l1 = s0
                pc = 93; continue
            case 93:
                s0 = globals[230]
                s1 = globals[230]
                s1 = try object(s1).data.count
                s2 = 1
                s1 = narrow32(s1 &- s2)
                s0 = try element(s0, s1)
                s1 = 10
                s0 = narrow32(s0 &* s1)
                s1 = l1
                s2 = 48
                s1 = narrow32(s1 &- s2)
                s0 = narrow32(s0 &+ s1)
                s1 = 6
                s0 = narrow32(s0 &+ s1)
                s1 = s0
                l2 = s1
                s1 = 6
                if s0 <= s1 { pc = 132; continue }
                s0 = l2
                s1 = 27
                if s0 > s1 { pc = 132; continue }
                s0 = l2
                s0 = narrow8(s0)
                try prepareMission(s0)
                pc = 132; continue
            case 132:
                return
            case 133:
                s0 = 0
                globals[231] = s0
                s0 = l0
                s1 = 3
                if s0 != s1 { pc = 150; continue }
                s0 = 1000000
                globals[149] = s0
                pc = 249; continue
            case 150:
                s0 = l0
                s1 = 9
                if s0 != s1 { pc = 198; continue }
                s0 = make("StringBuffer")
                s1 = s0
                s1 = Self.reportedMemoryBytes
                s0 = try appendText(s0, number: s1)
                s1 = string("_")
                s0 = try appendText(s0, from: s1)
                s1 = Self.reportedMemoryBytes
                s0 = try appendText(s0, number: s1)
                s0 = try string(object(s0).text)
                s0 = try encodeGlyphs(s0)
                globals[229] = s0
                pc = 249; continue
            case 198:
                s0 = l0
                s1 = 4
                if s0 != s1 { pc = 210; continue }
                s0 = 0
                globals[108] = s0
                pc = 249; continue
            case 210:
                s0 = l0
                s1 = 5
                if s0 != s1 { pc = 249; continue }
                s0 = 1
                globals[108] = s0
                pc = 249; continue
            case 222:
                s0 = globals[230]
                s1 = globals[231]
                s0 = try element(s0, s1)
                s1 = l0
                if s0 != s1 { pc = 245; continue }
                s0 = globals[231]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                s0 = narrow8(s0)
                globals[231] = s0
                pc = 249; continue
            case 245:
                s0 = 0
                globals[231] = s0
                pc = 249; continue
            case 249:
                s0 = l0
                s1 = 1
                if s0 == s1 { pc = 260; continue }
                s0 = l0
                s1 = 13
                if s0 != s1 { pc = 283; continue }
                pc = 260; continue
            case 260:
                s0 = globals[221]
                s0 = try object(s0).data.count
                s1 = 2
                if s0 != s1 { pc = 283; continue }
                s0 = globals[221]
                s1 = 1
                s0 = try element(s0, s1)
                s0 = string(String(s0))
                globals[218] = s0
                try handleMenuSelection()
                return
            case 283:
                s0 = l0
                if s0 == 0 { pc = 299; continue }
                s0 = l0
                s1 = 10
                if s0 == s1 { pc = 299; continue }
                s0 = l0
                s1 = 12
                if s0 != s1 { pc = 314; continue }
                pc = 299; continue
            case 299:
                s0 = globals[221]
                s1 = 0
                s0 = try element(s0, s1)
                s0 = string(String(s0))
                globals[218] = s0
                try handleMenuSelection()
                return
            case 314:
                s0 = globals[212]
                if s0 == 0 { pc = 411; continue }
                s0 = 0
                l1 = s0
                s0 = l0
                s1 = 2
                if s0 != s1 { pc = 332; continue }
                s0 = -1
                l1 = s0
                pc = 366; continue
            case 332:
                s0 = l0
                s1 = 3
                if s0 != s1 { pc = 342; continue }
                s0 = 1
                l1 = s0
                pc = 366; continue
            case 342:
                s0 = l0
                s1 = 7
                if s0 != s1 { pc = 356; continue }
                s0 = globals[204]
                s0 = narrow32(0 &- s0)
                l1 = s0
                pc = 366; continue
            case 356:
                s0 = l0
                s1 = 9
                if s0 != s1 { pc = 366; continue }
                s0 = globals[204]
                l1 = s0
                pc = 366; continue
            case 366:
                s0 = l1
                if s0 == 0 { pc = 411; continue }
                s0 = globals[206]
                s1 = l1
                s0 = narrow32(s0 &+ s1)
                globals[206] = s0
                s0 = globals[206]
                if s0 >= 0 { pc = 388; continue }
                s0 = 0
                globals[206] = s0
                pc = 388; continue
            case 388:
                s0 = globals[206]
                s1 = globals[205]
                s2 = globals[204]
                s1 = narrow32(s1 &- s2)
                if s0 <= s1 { pc = 411; continue }
                s0 = globals[205]
                s1 = globals[204]
                s0 = narrow32(s0 &- s1)
                globals[206] = s0
                pc = 411; continue
            case 411:
                return
            default: throw Fault.game
            }
        }
    }

    func handleChoiceMenuKey(_ a0: Int) throws {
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
                s0 = globals[216]
                s1 = 2
                if s0 != s1 { pc = 161; continue }
                s0 = l0
                s1 = 10
                if s0 == s1 { pc = 25; continue }
                s0 = l0
                s1 = 12
                if s0 != s1 { pc = 56; continue }
                s0 = globals[227]
                if s0 != 0 { pc = 56; continue }
                pc = 25; continue
            case 25:
                s0 = globals[227]
                if s0 == 0 { pc = 43; continue }
                s0 = globals[226]
                s1 = globals[206]
                s2 = s0
                s3 = s1
                s2 = try element(s2, s3)
                s3 = 1
                s2 = narrow32(s2 ^ s3)
                try store(s0, s1, narrow8(s2))
                return
            case 43:
                s0 = globals[206]
                s0 = string(String(s0))
                globals[218] = s0
                try handleMenuSelection()
                return
            case 56:
                s0 = l0
                if s0 == 0 { pc = 66; continue }
                s0 = l0
                s1 = 12
                if s0 != s1 { pc = 134; continue }
                pc = 66; continue
            case 66:
                s0 = globals[227]
                if s0 == 0 { pc = 121; continue }
                s0 = make("StringBuffer")
                s1 = s0
                l1 = s0
                s0 = 0
                l2 = s0
                pc = 82; continue
            case 82:
                s0 = l2
                s1 = globals[226]
                s1 = try object(s1).data.count
                if s0 >= s1 { pc = 111; continue }
                s0 = l1
                s1 = globals[226]
                s2 = l2
                s1 = try element(s1, s2)
                s0 = try appendText(s0, boolean: s1 != 0)
                s1 = 59
                s0 = try appendText(s0, character: s1)
                l2 = narrow32(l2 &+ (1))
                pc = 82; continue
            case 111:
                s0 = l1
                s0 = try string(object(s0).text)
                globals[218] = s0
                pc = 130; continue
            case 121:
                s0 = globals[206]
                s0 = string(String(s0))
                globals[218] = s0
                pc = 130; continue
            case 130:
                try handleMenuSelection()
                return
            case 134:
                s0 = l0
                s1 = 1
                if s0 == s1 { pc = 145; continue }
                s0 = l0
                s1 = 13
                if s0 != s1 { pc = 161; continue }
                pc = 145; continue
            case 145:
                s0 = globals[221]
                s0 = try object(s0).data.count
                s1 = 1
                if s0 <= s1 { pc = 161; continue }
                s0 = 0
                globals[218] = s0
                try handleMenuSelection()
                return
            case 161:
                s0 = l0
                s1 = 1
                if s0 == s1 { pc = 172; continue }
                s0 = l0
                s1 = 13
                if s0 != s1 { pc = 188; continue }
                pc = 172; continue
            case 172:
                s0 = globals[221]
                s0 = try object(s0).data.count
                s1 = 1
                if s0 <= s1 { pc = 188; continue }
                s0 = 0
                globals[218] = s0
                try handleMenuSelection()
                return
            case 188:
                s0 = l0
                if s0 == 0 { pc = 204; continue }
                s0 = l0
                s1 = 10
                if s0 == s1 { pc = 204; continue }
                s0 = l0
                s1 = 12
                if s0 != s1 { pc = 225; continue }
                pc = 204; continue
            case 204:
                s0 = make("Short")
                s1 = s0
                s2 = globals[222]
                s3 = globals[206]
                s2 = try element(s2, s3)
                try object(s1).number = s2
                globals[218] = s0
                try handleMenuSelection()
                return
            case 225:
                s0 = l0
                s1 = 3
                if s0 != s1 { pc = 298; continue }
                s0 = globals[206]
                s1 = globals[207]
                if s0 >= s1 { pc = 260; continue }
                s0 = globals[233]
                if s0 == 0 { pc = 260; continue }
                s0 = globals[212]
                if s0 == 0 { pc = 260; continue }
                s0 = globals[207]
                globals[206] = s0
                pc = 268; continue
            case 260:
                s0 = globals[206]
                s1 = 1
                s0 = narrow32(s0 &+ s1)
                globals[206] = s0
                pc = 268; continue
            case 268:
                s0 = globals[206]
                s1 = globals[222]
                s1 = try object(s1).data.count
                if s0 < s1 { pc = 400; continue }
                s0 = globals[233]
                if s0 == 0 { pc = 293; continue }
                s0 = globals[206]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[206] = s0
                return
            case 293:
                s0 = 0
                globals[206] = s0
                return
            case 298:
                s0 = l0
                s1 = 2
                if s0 != s1 { pc = 338; continue }
                s0 = globals[206]
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[206] = s0
                s0 = globals[206]
                if s0 >= 0 { pc = 400; continue }
                s0 = globals[233]
                if s0 == 0 { pc = 328; continue }
                s0 = 0
                globals[206] = s0
                return
            case 328:
                s0 = globals[222]
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[206] = s0
                return
            case 338:
                s0 = l0
                s1 = 7
                if s0 != s1 { pc = 370; continue }
                s0 = globals[206]
                s1 = globals[207]
                s0 = narrow32(s0 &- s1)
                globals[206] = s0
                s0 = globals[206]
                if s0 >= 0 { pc = 400; continue }
                s0 = globals[222]
                s0 = try object(s0).data.count
                s1 = 1
                s0 = narrow32(s0 &- s1)
                globals[206] = s0
                return
            case 370:
                s0 = l0
                s1 = 9
                if s0 != s1 { pc = 400; continue }
                s0 = globals[206]
                s1 = globals[207]
                s0 = narrow32(s0 &+ s1)
                globals[206] = s0
                s0 = globals[206]
                s1 = globals[222]
                s1 = try object(s1).data.count
                if s0 < s1 { pc = 400; continue }
                s0 = 0
                globals[206] = s0
                pc = 400; continue
            case 400:
                return
            default: throw Fault.game
            }
        }
    }

    func setFormattedMessage(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var s0 = 0
        var s1 = 0
        s0 = l0
        s1 = l1
        s0 = try formatLocalizedGlyphs(s0, s1)
        globals[229] = s0
        return
    }

    func setMessageCaption(_ a0: Int) throws {
        let l0 = a0
        var s0 = 0
        s0 = l0
        s0 = try localizedGlyphs(s0)
        globals[220] = s0
        return
    }

    func setFormattedMessageCaption(_ a0: Int, _ a1: Int) throws {
        let l0 = a0
        let l1 = a1
        var s0 = 0
        var s1 = 0
        s0 = l0
        s1 = l1
        s0 = try formatLocalizedGlyphs(s0, s1)
        globals[220] = s0
        return
    }

    @discardableResult func characterCountForWidth(_ a0: Int) throws -> Int {
        let l0 = a0
        var s0 = 0
        var s1 = 0
        var s2 = 0
        s0 = l0
        s1 = globals[234]
        s0 = narrow32(s0 / (try divisor(s1)))
        s1 = l0
        s2 = globals[234]
        s1 = try roundsUpForLayout(s1, s2)
        s0 = narrow32(s0 &+ s1)
        return s0
    }

    func initializeMenuState() throws {
        var s0 = 0
        var s1 = 0
        var s2 = 0
        s0 = 2
        globals[185] = s0
        s0 = globals[251]
        s1 = 9
        s0 = try element(s0, s1)
        s1 = 3
        s0 = try element(s0, s1)
        s1 = globals[251]
        s2 = 38
        s1 = try element(s1, s2)
        s2 = 3
        s1 = try element(s1, s2)
        s0 = narrow32(s0 &- s1)
        s1 = 1
        s0 = narrow32(s0 &+ s1)
        s1 = 1
        s0 = narrow32(s0 &>> (s1 & 31))
        globals[186] = s0
        s0 = globals[251]
        s1 = 9
        s0 = try element(s0, s1)
        s1 = 3
        s0 = try element(s0, s1)
        s1 = 2
        s0 = narrow32(s0 &+ s1)
        globals[187] = s0
        s0 = globals[251]
        s1 = 44
        s0 = try element(s0, s1)
        s1 = 2
        s0 = try element(s0, s1)
        globals[211] = s0
        s0 = 1
        globals[213] = s0
        s0 = values([8, 8, 8, 8, 8, 8, 8, 0], "[B")
        globals[230] = s0
        return
    }
}
