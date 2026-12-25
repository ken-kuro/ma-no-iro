# Ma no Iro for Ghostty

間の色 Ma no Iro for [Ghostty](https://ghostty.org), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day).

The two files in `themes/` are generated from `palette.json` by `tools/build.py`. Do not edit them; edit `templates/theme.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md). Needs Ghostty 1.2.0 or later.

## What is mapped

| SPEC 6.7 element | Ghostty key | Token |
| --- | --- | --- |
| Background, foreground | `background`, `foreground` | `base`, `text` |
| Cursor, text under cursor | `cursor-color`, `cursor-text` | `seed`, `base` |
| Selection | `selection-background` | `hl_high` |
| Inactive pane border | `split-divider-color` | `overlay` |
| The 16 ANSI colours | `palette` 0 to 15 | the `ansi` map |

Selected text keeps its own colour (`selection-foreground = cell-foreground`), so a selection never changes the hue of what is under it (SPEC R5). This value is what needs Ghostty 1.2.0.

## What is not mapped

- **Active pane border** (`home`). Ghostty draws one divider colour for every split and marks the unfocused pane by dimming it, so there is no key to give the active pane its own border.
- **Bell** (`yellow`). Ghostty has no bell colour.
- **Tab strip and active tab** (`mantle`, `base`). The tab bar is drawn by the system. The titlebar colour keys work only in the GTK app and only with `window-theme = ghostty`, so the theme leaves them alone.

## Check

Run `samples/terminal.sh` inside Ghostty in each flavor. Every row should match the token it names.
