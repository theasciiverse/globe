# Changes from upstream

This is the Asciiverse packaging of DocAtPrompt's globe
(github.com/DocAtPrompt/globe, the `upstream` remote), a turning Earth in
half blocks with the live sun, city lights, clouds, Moon and stars. Its
history is kept whole, up to upstream's commit `ece75f6` (2026-05-16);
everything after it is ours, on branch `asciiverse`. MIT License
(`LICENSE`), like the original; the map data's sources are in `NOTICE`.

## Quitting (`src/main.rs`)

- Ctrl+C quits. In raw mode it arrives as a key, and it matched `c`, so
  it toggled the clouds instead.
- SIGTERM, SIGHUP and SIGINT quit with the terminal put back. Upstream
  had no handler: SIGTERM killed it on the alternate screen with raw mode
  on. A signal thread sets a flag the loop checks every frame; if the loop
  has not stopped 300 ms later (crossterm's input poll can spin on a tty
  that has gone away) the thread puts the terminal back and exits.

## 24-bit colour (`src/render.rs`, `src/tui.rs`, `src/main.rs`)

Where the terminal says it takes 24-bit colour (`COLORTERM` truecolor or
24bit, or Windows Terminal's `WT_SESSION`), `rgb_to_ansi` hands back the
colour itself and `FrameBuffer::flush_diff` writes it as `38;2`/`48;2`.
Otherwise the 256 colours as upstream (`rgb_to_256`, upstream's quantiser
unchanged). In the 256-colour cube the night side's land (20,50,20)
rounds up to (0,95,0), as bright as daylit grass; in 24-bit the
terminator is a soft gradient and the night side dark under its city
lights. Cell colours are a `Col` (`u32`): an ANSI index, or a 24-bit
colour with `TRUECOLOR_BIT` set.

## Session log

`log` and `env_logger`: `RUST_LOG=debug globe 2>globe.log` records start
size, colour mode, every input event, resizes, quit, signals and a state
line every second (position, zoom, mode, rotation, freeze, clouds, help).

## Packaging

- `.github/workflows/release.yml`: on `*-av.*` tags, static musl Linux
  (x86_64, aarch64), macOS (x86_64, arm64) and Windows MSVC (x86_64,
  arm64), archives `globe-<target>.tar.gz`/`.zip` with the binary at the
  top plus LICENSE, README.md and PATCHES.md, and SHA256SUMS.
- `asciiverse/record-preview.sh` records the 100x30 catalog preview
  `asciiverse/globe.cast` (keys through tmux), re-encoded by
  `asciiverse/cast-cap-fps.py` (from Horizon's packaging).
