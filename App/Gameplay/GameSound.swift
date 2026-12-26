import AVFoundation
import Foundation

extension GameResources {
    func midiPlayer(_ track: Track) throws -> AVMIDIPlayer {
        try AVMIDIPlayer(contentsOf: midiURL(track), soundBankURL: soundBankURL)
    }
}

extension Game {
    private enum SoundBankField: Int {
        case tracks = 82
        case activeTrack = 83
        case loopCount = 84
        case selectedTrackIndex = 87
    }

    func loadGameSounds() throws {
        let bank = make("c")
        let soundBank = try object(bank)
        soundBank.fields[SoundBankField.loopCount.rawValue] = 1
        var tracks = try GameResources.Track.allCases.map { track -> Int in
            guard FileManager.default.fileExists(atPath: resources.midiURL(track).path) else { return 0 }
            let handle = make("Player")
            try object(handle).track = track
            return handle
        }
        // The original eighth slot (prison) has no track in this edition.
        tracks.append(0)
        soundBank.fields[SoundBankField.tracks.rawValue] = values(tracks)
        globals[107] = bank
    }

    func playSound(_ bank: Int, _ trackIndex: Int, _ loopCount: Int) throws {
        let enabled = trackIndex < 4 ? globals[85] : globals[86]
        guard enabled != 0 else { return }
        let soundBank = try object(bank)
        let track = try element(soundBank.fields[SoundBankField.tracks.rawValue] ?? 0, trackIndex)
        guard track != 0 else { return }

        soundBank.fields[SoundBankField.selectedTrackIndex.rawValue] = trackIndex
        soundBank.fields[SoundBankField.loopCount.rawValue] = loopCount
        try stopSound(bank)
        do {
            try setLoopCount(track, count: loopCount)
            try startTrack(track)
            soundBank.fields[SoundBankField.activeTrack.rawValue] = track
        } catch {
            soundBank.fields[SoundBankField.activeTrack.rawValue] = track
            try stopSound(bank)
        }
    }

    func selectedSoundIndex(in soundBank: Int) throws -> Int {
        try object(soundBank).fields[SoundBankField.selectedTrackIndex.rawValue] ?? 0
    }

    func stopSound(_ soundBank: Int) throws {
        let bank = try object(soundBank)
        let player = bank.fields[SoundBankField.activeTrack.rawValue] ?? 0
        guard player != 0 else { return }
        try? stopTrack(player)
        bank.fields[SoundBankField.activeTrack.rawValue] = 0
    }

    func applySoundSettings() throws {
        let reply = globals[218]
        guard reply != 0 else { return }
        for index in 1...2 {
            let enabled = try text(readOptionValue(reply, index)) == "true"
            try store(globals[170], index - 1, enabled ? 1 : 0)
        }
        saveOptions()
    }

    func showSoundSettings() throws {
        var l0 = 0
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
        s0 = values([213, 212], "array")
        l0 = s0
        s0 = 4
        s1 = 1
        s2 = 0
        s3 = l0
        s4 = 0
        s5 = 0
        s6 = 2
        s6 = try array(s6, "array")
        s7 = s6
        s8 = 0
        s9 = globals[170]
        s10 = 0
        s9 = try element(s9, s10)
        try store(s7, s8, narrow8(s9))
        s7 = s6
        s8 = 1
        s9 = globals[170]
        s10 = 1
        s9 = try element(s9, s10)
        try store(s7, s8, narrow8(s9))
        s7 = 208
        s8 = 2
        try showChoiceMenu(s0, s1, s2, s3, s4, s5, s6, s7, s8)
        return
    }
}
