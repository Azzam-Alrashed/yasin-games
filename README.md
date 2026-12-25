# ألعاب ياسين · Yasin Games

ألعاب صغيرة مكتوبة كلها بـ[لغة ياسين](https://github.com/Azzam-Alrashed/Yasin)، وتلعب لحالها.

Small games written entirely in [Yasin](https://github.com/Azzam-Alrashed/Yasin), an Arabic programming language. They play by themselves.

| اللعبة · Game | الملف · File |
|---|---|
| دووم · Doom | `doom/دووم.يس` |
| مباراة كرة قدم · Football match | `football/مباراة.يس` |
| خمّن الرقم · Guess the number, with three hints | `guess/خمن.يس` |
| مداقش · Madagish, a card game with betting | `madagish/مداقش.يس` |
| باك مان · Pac-Man | `pacman/باك-مان.يس` |
| سباق القطط · Cat race | `race/سباق.يس` |
| صاروخ القمر · A rocket that reaches the moon or explodes | `rocket/صاروخ.يس` |
| وين الكنز؟ · Find the treasure in three chests | `treasure/كنز.يس` |
| زومبي · Zombies | `zombies/زومبي.يس` |

## التشغيل · Run

You need the [Yasin compiler](https://github.com/Azzam-Alrashed/Yasin).

```bash
yasin شغّل pacman/باك-مان.يس
```

`pacman` and `madagish` can be watched in a terminal. The others print for a graphical screen: `doom`, `zombies` and `football` print frames as numbers, and `guess`, `race`, `rocket` and `treasure` print drawing orders. Most games save a small `.txt` play counter in the current folder, so each run is different.

**Not yet:** `guess`, `race`, `rocket` and `treasure` use definitions with two inputs (`لـ`), which the published compiler does not have yet. The other five work today.

Check them all with `mise run check`.
