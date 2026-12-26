import AudioToolbox
import Foundation

@MainActor
enum AudioChecks {
    static func run(resources: URL, decodeMIDI: Bool) throws {
        let assets = GameResources(directory: resources)
        let bank = try Data(contentsOf: assets.soundBankURL)
        try GameplayCheck.expect(bank.starts(with: "RIFF".utf8) && bank.dropFirst(8).starts(with: "sfbk".utf8),
                                 "Pocket.sf2 must contain a SoundFont bank")

        let tracks = GameResources.Track.allCases
        try GameplayCheck.expect(tracks.map(\.rawValue) == ["menu", "plan", "rob", "tik", "fail", "succ", "alarm"],
                                 "The game uses fixed sound indices")
        for track in tracks {
            let url = assets.midiURL(track)
            let filename = url.lastPathComponent
            let data = try Data(contentsOf: url)
            try checkSequence(data, filename: filename)
            if decodeMIDI {
                let player = try assets.midiPlayer(track)
                try GameplayCheck.expect(player.duration > 0, "Expected AVMIDIPlayer to load \(filename)")
            }
        }
        print(decodeMIDI ? "PASS: Seven MIDI sequences and SoundFont loading with AVFoundation"
                         : "PASS: Seven MIDI sequences and bundled SoundFont")
    }

    // AudioToolbox can parse a sequence without setting up a playback device.
    private static func checkSequence(_ data: Data, filename: String) throws {
        var sequence: MusicSequence?
        let creation = NewMusicSequence(&sequence)
        guard creation == noErr, let sequence else {
            throw GameplayCheck.Failure(description: "Could not create a MIDI sequence for \(filename) (\(creation))")
        }
        defer { DisposeMusicSequence(sequence) }

        let load = MusicSequenceFileLoadData(sequence, data as CFData, .midiType, [])
        try GameplayCheck.expect(load == noErr, "Could not parse \(filename) as MIDI (\(load))")

        var trackCount: UInt32 = 0
        let count = MusicSequenceGetTrackCount(sequence, &trackCount)
        try GameplayCheck.expect(count == noErr && trackCount > 0, "Expected a MIDI track in \(filename)")
        var longestTrack: MusicTimeStamp = 0
        for index in 0..<trackCount {
            var track: MusicTrack?
            let trackStatus = MusicSequenceGetIndTrack(sequence, index, &track)
            guard trackStatus == noErr, let track else {
                throw GameplayCheck.Failure(description: "Cannot read track \(index) in \(filename) (\(trackStatus))")
            }
            var length: MusicTimeStamp = 0
            var lengthSize = UInt32(MemoryLayout<MusicTimeStamp>.size)
            let status = MusicTrackGetProperty(track, kSequenceTrackProperty_TrackLength, &length, &lengthSize)
            try GameplayCheck.expect(status == noErr, "Cannot read track length in \(filename) (\(status))")
            longestTrack = max(longestTrack, length)
        }
        try GameplayCheck.expect(longestTrack > 0, "Expected a nonempty MIDI sequence in \(filename)")
    }
}
