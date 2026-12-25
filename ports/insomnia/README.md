# Ma no Iro for Insomnia

間の色 Ma no Iro for [Insomnia](https://insomnia.rest), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day).

This directory is an Insomnia plugin. `package.json` and `main.js` are generated from `palette.json` by `tools/build.py`. Do not edit them; edit the templates in `templates/` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

Insomnia has a light slot and a dark slot and can follow the system appearance, so with Byakuroku in one and Kuromurasaki in the other it switches by itself.

## What is mapped

| Insomnia | Token |
| --- | --- |
| Background, text | `base`, `text` |
| Sidebar and app header | `mantle` |
| Dialogs, dropdowns, tooltips | `surface` |
| Success (GET, 2xx) | `function` |
| Notice and warning | `yellow` |
| Danger (DELETE, errors) | `red` |
| Surprise (POST, the accent) | `keyword` |
| Info (PUT, PATCH) | `blue` |
| Links | `blue` |
| Text on any of those backgrounds | `base` |
| Highlights, from faintest to strongest | `hl_low`, `hl_med`, `hl_high`, `overlay`, `dim`, `muted` |

## Where Insomnia differs from the role map

- **Seven semantic colours, not roles.** Insomnia themes are built from success, notice, warning, danger, surprise and info, and it derives the editor's syntax colours from them. The role map of SPEC 6.1 cannot be applied token by token.
- **Notice and warning** are both `yellow`. The palette has one signal yellow and no orange.
- **The accent is purple in both flavors.** Insomnia uses "surprise" as its accent, and it is `keyword` here so that request methods keep one meaning across flavors, instead of following `home`.
