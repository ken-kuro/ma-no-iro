# Ma no Iro for opencode

間の色 Ma no Iro for [opencode](https://opencode.ai), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day). Needs opencode 2.

`themes/ma-no-iro.json` is one theme holding both flavors as its dark and light modes. It is generated from `palette.json` by `tools/build.py`. Do not edit it; edit `templates/ma-no-iro.json.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

## What is mapped

- **Text and grounds:** `text`, `muted`, `dim`; `base`, with `surface`, `overlay` and `hl_high` as the raised steps. Borders `overlay`, scrollbar `dim`.
- **The accent** is `home`: selected and focused items, form fields.
- **Feedback:** error `red` on `error_bg`, warning `yellow_text` on `warning_bg`, info `blue` on `info_bg`, success `function`.
- **Diffs** (SPEC 6.5): `function` and `red` text on `diff_add` and `diff_delete`, hunk headers `special`.
- **Search:** `search` and `search_current`.
- **Syntax** (6.1) and **Markdown** (6.3), within the nine syntax and fourteen Markdown slots opencode has.

## Where opencode differs from the palette

- **Hue scales.** opencode asks each mode for nine-step scales of an accent and a neutral, and derives nothing from them here: every token is set to a palette value. The neutral scale lists the palette's greys by role; the accent and the four chart hues are one colour repeated, since the palette has no nine steps of any hue.
- **Nine syntax slots.** Constants, escapes and decorators share `number` (`special`); parameters and properties share `variable` (`text`). There are no italics.
- **The written format is opencode 2's.** opencode 1 and its forks read an older format and will not load this file.
