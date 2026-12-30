# Bloodclick

Press the trackpad with three fingers to middle-click. For macOS, written in [Blood](https://blood-lang.org). No settings, menu or window.

It's a rewrite of [MiddleClick](https://github.com/artginzburg/MiddleClick) that does only this one thing.

## How much smaller

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/numbers-dark.svg">
  <img src="docs/numbers-light.svg" alt="App size: Bloodclick 96 KB, MiddleClick 568 KB. Memory: Bloodclick 3.1 MB, MiddleClick 11.4 MB. CPU time in one minute of use: Bloodclick 48 ms, MiddleClick 95 ms. Lines of code: Bloodclick 274, MiddleClick 1,856." width="760">
</picture>

Both use next to no CPU while the trackpad is untouched. MiddleClick also does more, which is part of the difference. [All numbers](docs/numbers.md)

## Build

```sh
./build.sh    # needs Blood 0.0.26 and clang 16 or newer, on Apple silicon; makes Bloodclick.app
blood test
```

`SIGN_ID="Apple Development: …" ./build.sh` signs it with your certificate, so macOS keeps its permission when you rebuild.

## Use

1. Move `Bloodclick.app` to `/Applications` and open it.
2. Allow it in System Settings → Privacy & Security → Accessibility.
3. To start it with your Mac, add it in System Settings → General → Login Items.

Only a press counts, not a tap. To quit, run `pkill -x Bloodclick`.

## How it works

Everything is in [`src/main.blood`](src/main.blood). Apple's private MultitouchSupport framework reports how many fingers are down. When a click arrives with exactly three, an event tap turns it into a middle click.

## License

[GPL-3.0](LICENSE), like MiddleClick by Arthur Ginzburg and its contributors, which this is based on.
