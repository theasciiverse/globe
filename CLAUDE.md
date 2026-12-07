# globe (Asciiverse packaging)

DocAtPrompt's turning Earth (Rust, crossterm, MIT, 2026-05-16), packaged
for the Asciiverse catalog (kind `art`, id `globe`), binary `globe`.
Upstream history kept to `ece75f6`; ours on branch `asciiverse`. Changes
in `PATCHES.md`; map data sources in upstream's `NOTICE`.

- Remotes: `upstream` is github.com/DocAtPrompt/globe; `origin` is
  github.com/theasciiverse/globe.
- Build: `cargo build --release`; upstream's 99 tests with `cargo test`.
- Release: tag `v<date of upstream's last commit>-av.<n>` (first
  `v2026.05.16-av.1`); the workflow builds static musl Linux, macOS and
  Windows. Windows is checked by the CI build only, never run locally.
- av starts it as `globe`; q, Esc and Ctrl+C quit.
- 24-bit colour when `COLORTERM` says so, upstream's 256 colours otherwise.
- Preview: `asciiverse/record-preview.sh target/release/globe
  asciiverse/globe.cast` (needs tmux, asciinema 3 and uv); about 7 MB.
- Session log: `RUST_LOG=debug globe 2>globe.log`.
