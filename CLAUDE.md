# Yasin games

Nine small games written in the Yasin language, one folder per game. They play by themselves.

## Commands
- Check everything (run before saying done): `mise run check` (uses `yasin` from `$YASIN` or PATH, or builds it into `.yasin/`)

## Gotchas
- `شاشة.يس` (drawing orders) is the same file in `guess`, `race`, `rocket` and `treasure`, copied from yasin-os. Change all copies together.
- Most games save a `.txt` play counter in the current folder to pick a different round each time. These are ignored by git.
- A new game must be added to the list in `tests/run.sh`.
- `guess`, `race`, `rocket` and `treasure` need two-input definitions (`لـ`), not in the published compiler yet. `tests/run.sh` skips them when the compiler lacks `لـ`; set `YASIN` to the full path of a newer one to test all nine.
