# Stolen in 60 Seconds — iPad port

This is a native Swift 6 port of the supplied English MIDP 2.0 build (1.9.2).
The app uses UIKit and does not embed a JVM. The original artwork, text, levels,
and MIDI sequences come from the supplied JAR. Keep the game and its assets
private unless you have permission to distribute them.

## Play

Open [Game.xcodeproj](Game.xcodeproj) with Xcode, select **Game**, choose an
iPad simulator and press **Run**. For a physical iPad, select your development
team under **Signing & Capabilities** and use a unique bundle identifier.
The target supports iPadOS 17 and later. No Java installation, package manager
or generation step is needed to build the included sources.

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
* [Game.swift](App/Game.swift) contains the game methods generated from the
  JAR. [classes.rb](Tools/classes.rb) reads the CLDC classes and
  [translate.rb](Tools/translate.rb) converts each method into a Swift function.
  The translator resolves stack slots to local variables and branches to
  Swift control flow before compilation. Obfuscated names remain where their
  meanings are unknown. Change the generator rather than editing its output.

Network requests and external links are disabled,
and the ad SDK is not bundled. The original MIDI files use a small synthesized
SoundFont from [bank.rb](Tools/bank.rb), so instruments differ from an old phone.

## Verification

The [Swift test harness](Tools/Test.swift) runs on macOS with Xcode.
Ruby is needed only to regenerate the sources and SoundFont.

```sh
# Optional: regenerate from the exact supplied JAR (checks SHA-256).
sh Tools/regenerate.sh

# Compile the Mac test harness and replay the Training route.
sh Tools/test.sh
```

The test uses a separate defaults suite, checks MIDI loading and startup,
replays touch inputs through the first planning screen, checks pause/resume,
and exercises the game's save/load methods and main-menu Exit action. It writes frames to
`.build/NNN.png`. Pass custom events as `frame:x:y` or `frame:keycode` to
replace the default route, e.g. `sh Tools/test.sh 25:40:610 45:240:165`.
Frame numbers exclude the display time of the splash screens.

This is a development build, not a signed distribution package. The test
does not cover every mission, physical-device audio, or App Store readiness.
