<img src="icon/icon.png" alt="" width="112">

# Bloodclick

[![BloodPkg](https://bloodpkg.org/badge/extoci/bloodclick.svg)](https://bloodpkg.org/pkg/extoci/bloodclick/)

Press the trackpad with three fingers to middle-click. For macOS, written in [Blood](https://blood-lang.org). No settings, menu or window.

It's a rewrite of [MiddleClick](https://github.com/artginzburg/MiddleClick) that does only this one thing.

## How much smaller

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/numbers-dark.svg">
  <img src="docs/numbers-light.svg" alt="App size: Bloodclick 144 KB, MiddleClick 568 KB. Memory: Bloodclick 3.1 MB, MiddleClick 11.4 MB. CPU time in one minute of use: Bloodclick 48 ms, MiddleClick 95 ms. Lines of code: Bloodclick 298, MiddleClick 1,856." width="760">
</picture>

Both use next to no CPU while the trackpad is untouched. MiddleClick also does more, which is part of the difference. [All numbers](docs/numbers.md)

## Install

For Apple silicon, macOS 15 or newer:

```sh
curl -fL https://github.com/extoci/bloodclick/releases/latest/download/Bloodclick.zip -o /tmp/Bloodclick.zip
ditto -xk /tmp/Bloodclick.zip /Applications
open /Applications/Bloodclick.app
```

Then allow it in System Settings → Privacy & Security → **Device Control and Data Access** (called **Accessibility** before macOS 27). It starts working by itself, and it starts with your Mac from then on. You can turn that off in General → Login Items.

If it isn't in the list or the switch does nothing, reset it and open it again:

```sh
pkill -x Bloodclick
tccutil reset Accessibility io.extoci.bloodclick
open /Applications/Bloodclick.app
```

The app isn't notarized by Apple. If you download it with a browser instead, macOS blocks it until you run `xattr -d com.apple.quarantine /Applications/Bloodclick.app`.

Only a press counts, not a tap. To quit, run `pkill -x Bloodclick`.

## Build

```sh
./build.sh    # needs Blood 0.0.26 and clang 16 or newer, on Apple silicon; makes Bloodclick.app
blood test
```

`SIGN_ID="Apple Development: …" ./build.sh` signs it with your certificate, so macOS keeps its permission when you rebuild.

## How it works

Everything is in [`src/main.blood`](src/main.blood). Apple's private MultitouchSupport framework reports how many fingers are down. When a click arrives with exactly three, an event tap turns it into a middle click.

## License

[GPL-3.0](LICENSE), like MiddleClick by Arthur Ginzburg and its contributors, which this is based on.
