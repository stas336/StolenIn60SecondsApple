# Stolen in 60 Seconds — Apple port

This is a native Swift 6 port of the supplied English MIDP 2.0 build (1.9.2).
The app uses UIKit and does not embed a JVM. The original artwork, text, levels,
and MIDI sequences come from the supplied JAR. Keep the game and its assets
private unless you have permission to distribute them.

## Play

Open [Game.xcodeproj](Game.xcodeproj) in Xcode and choose the scheme for your
device. All three builds share the Swift sources and bundled assets.

| Scheme | Run destination | Minimum version |
| --- | --- | --- |
| **Stolen in 60 Seconds** | iPad | iPadOS 17 |
| **Stolen in 60 Seconds iPhone** | iPhone | iOS 17 |
| **Stolen in 60 Seconds Mac** | My Mac (Mac Catalyst) on Apple Silicon | macOS 14 |

For a physical iPhone or iPad, select your development team under
**Signing & Capabilities** and use a unique bundle identifier.

* Tap to skip each logo. Tap the green check at the bottom left to continue.
* Choose **Game → Training**. In the office, tap a character or the plan to
  move the hand, then tap it again to interact. Hire Antonio and buy the
  crowbar. Close the tool panel and select the paper plan on the desk.
* Use the original on-screen controls. With a hardware keyboard, arrows move,
  Return/Space selects, Tab/Escape act as the left/right soft keys, and
  digits, `*` and `#` work as on a phone.
* The complete 480 × 640 game canvas scales to fill the window without
  cropping. Portrait is closest to the original proportions.
* Tap **Exit** in the main menu to select it, then tap it again to close
  the game window. If the system declines the request, the game stops and shows
  a **Play Again** option. Saves and settings remain in local app storage.

## Swift source

* [Main.swift](App/Main.swift) handles UIKit scenes, touch and keyboard input,
  edge-to-edge scaling, splash screens, pause/resume and the 60 ms frame timer.
* [Runtime.swift](App/Runtime.swift) owns the game state, object storage,
  frame updates and MIDI playback.
* [GameServices.swift](App/GameServices.swift) provides binary save encoding,
  collection operations and local save records.
* [Graphics.swift](App/Graphics.swift) renders the original sprites, text,
  clipping regions and offscreen buffers with Core Graphics.
* [Game.swift](App/Game.swift) ties together the scene lifecycle and frame updates.
  [Gameplay](App/Gameplay) groups the office, menus, missions, rendering,
  and saves by feature. [MissionState.swift](App/Gameplay/MissionState.swift)
  holds the live map, crew selection and route state.
* [GameSaves.swift](App/Gameplay/GameSaves.swift) reads and writes campaign
  progress, mission plans and high scores in the existing save formats.

Network requests and external links are disabled. The original MIDI files
play through the bundled SoundFont, so instruments differ from an old phone.

## Game content

[GameResources](App/GameServices.swift) provides typed access to the bundled
`dat` folder. The app uses the main bundle and the headless tests supply a
directory URL. ImageIO reads PNGs directly from their URLs. AVFoundation opens
each MIDI track with the SoundFont on first playback. The game caches the
player for subsequent plays.

[missions.json](App/dat/missions.json) contains the map tiles, objects, links,
and getaway positions for all 26 missions. Mission IDs match the saved campaign IDs.
The game converts tile rows to columns once when it decodes the layouts. Each
mission gets its own copy of the map for changes during play.

[localization.en.json](App/dat/localization.en.json) contains the English text
and bitmap font alphabet. Text IDs are referenced by the game. Use `\n` for
line breaks. [game-config.json](App/dat/game-config.json) contains display, menu,
and key settings.

## Command-line build

Run `./build.sh --help` for the package and test commands.

```sh
xcodebuild -project Game.xcodeproj -scheme 'Stolen in 60 Seconds' -configuration Debug \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath .build/xcode \
  CODE_SIGNING_ALLOWED=NO build
```

### Build an IPA

For a signed development IPA, set up signing under **Signing & Capabilities**
in Xcode and make sure your development provisioning profile includes the device.
Then run the command below to export `.build/ipa/Stolen-in-60-Seconds-iPad.ipa`.

```sh
./build.sh ipa
```

You can override the project's signing team and bundle identifier for this build.

```sh
DEVELOPMENT_TEAM=YOUR_TEAM_ID BUNDLE_ID=com.example.stolen60 ./build.sh ipa
```

To package the device build for signing later, run the command below. It writes
`.build/ipa/unsigned/Stolen-in-60-Seconds-iPad.ipa`, which requires signing before installation.

```sh
./build.sh ipa --unsigned
```

Add `--iphone` to either command for the iPhone target. Both commands use the
filename `Stolen-in-60-Seconds-iPhone.ipa` in their respective output directories.

### Package the Mac app

Run `./build.sh mac` to build and verify the arm64 Mac Catalyst app and create
`.build/mac/Stolen-in-60-Seconds-macOS-arm64.zip`. The app uses ad hoc signing.

Run `./build.sh packages` to build and verify all three release packages and
collect them in `.build/release`. Pass a directory to choose a different location.

## GitHub Actions releases

[Tests](.github/workflows/test.yml) runs the regression suite on pull requests
and every push to `master`, including merges. On a push to `master`, the same
Mac builds and verifies all three packages after the tests pass.
[Prerelease](.github/workflows/prerelease.yml) then publishes those packages
under `build-<commit SHA>` for the tested commit.

To publish a versioned [Release](.github/workflows/release.yml), open
**Actions → Release → Run workflow**, select `master`, and enter a version
such as `1.0` or `build-1.1`. After the tests and builds pass, GitHub publishes
a regular release tagged `build-1.0` or `build-1.1` for the tested commit.

Release assets are `Stolen-in-60-Seconds-iPad.ipa`,
`Stolen-in-60-Seconds-iPhone.ipa`, and
`Stolen-in-60-Seconds-macOS-arm64.zip`.
The mobile packages require signing before installation.
The workflow uses the built-in GitHub token to publish, so no signing secrets
or personal access token are needed for these builds.

## Regression tests

Run `./build.sh test` on macOS with Xcode. The headless suite uses isolated
test save data and starts in [GameplayCheck.swift](Tests/GameplayCheck.swift).

- Startup, keyboard menu navigation, Training recruitment and equipment,
  pause and resume, and the two-step Exit action.
- Editing and saving a Training route, continuing it in a fresh game, and
  playing it back in a live mission. The checks also verify links on the first
  campaign map. [MissionChecks.swift](Tests/MissionChecks.swift)
- Campaign serialization, Continue with a save from the initial commit,
  incomplete save recovery, settings, high scores, and record persistence. [SaveChecks.swift](Tests/SaveChecks.swift)
- Binary save encoding, signed numeric conversions, array copying, and heap collection. [GameServiceChecks.swift](Tests/GameServiceChecks.swift)
- Core Graphics clipping, graphics-state reset, and sprite placement. [GraphicsChecks.swift](Tests/GraphicsChecks.swift)
- Parsing all seven bundled MIDI tracks and checking the SoundFont header. [AudioChecks.swift](Tests/AudioChecks.swift)

Run `./build.sh test --audio` on a Mac with Core Audio to also check that
AVFoundation can load the tracks with the bundled SoundFont.

Run `./build.sh verify-ipa` after building the unsigned iPad IPA, or
`./build.sh verify-ipa --iphone` for the iPhone package. It checks the ZIP,
the device executable and family, signing status, and that the packaged assets
match `App/dat`. Pass an IPA path to verify a different build.
