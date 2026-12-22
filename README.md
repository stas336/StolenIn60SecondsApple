# Stolen in 60 Seconds — iPad port

This is a native Swift 6 port of the supplied English MIDP 2.0 build (1.9.2).
The app uses UIKit and does not embed a JVM. The original artwork, text, levels,
and MIDI sequences come from the supplied JAR. Keep the game and its assets
private unless you have permission to distribute them.

## Play

Open [Game.xcodeproj](Game.xcodeproj) with Xcode, select **Game**, choose an
iPad simulator and press **Run**. For a physical iPad, select your development
team under **Signing & Capabilities** and use a unique bundle identifier.
The target supports iPadOS 17 and later and builds directly from the Swift
sources and bundled assets.

* Tap to skip each logo. Tap the green check at the bottom left to continue.
* Choose **Game → Training**. In the office, tap a character or the plan to
  move the hand, then tap it again to interact. Hire Antonio and buy the
  crowbar. Close the tool panel and select the paper plan on the desk.
* Use the original on-screen controls. With a hardware keyboard, arrows move,
  Return/Space selects, Tab/Escape act as the left/right soft keys, and
  digits, `*` and `#` work as on a phone.
* The complete 480 × 640 game canvas scales to fill the iPad window without
  cropping. Portrait is closest to the original proportions.
* Tap **Exit** in the main menu to select it, then tap it again to close
  the game window. If iPadOS declines the request, the game stops and shows
  a **Play Again** option. Saves and settings remain in local app storage.

## Swift source

* [Main.swift](App/Main.swift) handles UIKit scenes, touch and keyboard input,
  edge-to-edge scaling, splash screens, pause/resume and the 60 ms frame timer.
* [Runtime.swift](App/Runtime.swift) owns the game state, object storage,
  frame updates and MIDI playback. [MIDP.swift](App/MIDP.swift) implements
  the phone APIs the game uses, including binary streams and local saves.
  The bundle identifier, record keys and save format match the previous port.
* [Graphics.swift](App/Graphics.swift) renders the original sprites, text,
  clipping regions and offscreen buffers with Core Graphics.
* [Game.swift](App/Game.swift) contains the Swift translation of the original
  game logic. Obfuscated names remain where their meanings are unknown.

Network requests and external links are disabled. The original MIDI files
play through the bundled SoundFont, so instruments differ from an old phone.

## Command-line build

```sh
xcodebuild -project Game.xcodeproj -scheme Game -configuration Debug \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath .build/xcode \
  CODE_SIGNING_ALLOWED=NO build
```
