# Ma no Iro for Claude Code

間の色 Ma no Iro for [Claude Code](https://claude.com/claude-code), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day).

The two files in `themes/` are generated from `palette.json` by `tools/build.py`. Do not edit them; edit `templates/theme.json.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

A Claude Code theme colours the interface: the accent, status colours, the input box, diffs and message backgrounds. Text printed by programs uses the terminal's own ANSI colours, so pair this with a terminal port (Ghostty, or any terminal that imports Ghostty themes).

## What is mapped

| Claude Code | Token |
| --- | --- |
| Accent, spinner, suggestions, usage meter | `home` |
| Text, secondary text, faint symbols | `text`, `muted`, `dim` |
| Success, error, warning | `function`, `red`, `yellow_text` |
| Merged pull request | `keyword` |
| Permission prompt, IDE indicator | `blue` |
| Plan mode, memory | `cyan` |
| Accept-edits mode | `keyword` |
| Added and removed lines, and words | `diff_add`, `diff_delete`, and their `_strong` steps |
| Message backgrounds, mouse selection, side panel | `surface`, `hl_high`, `mantle` |

## Where Claude Code differs from the palette

- **Shimmer.** Each animated token has a lighter partner for the spinner. The palette has no lighter step of an accent, so a shimmer runs from the colour to `text` (or `subtle` for the grey ones).
- **Eight subagent colours, seven rainbow colours.** The palette has six hues. Orange takes `string` for subagents and `special` in the rainbow, pink takes `special`, and indigo takes `string`.
- **Dimmed diffs** use the same washes as live diffs; the palette has no fainter step.
- **Code inside diffs and code blocks** is coloured by Claude Code's separate syntax theme, which the theme format has no tokens for. Keywords, strings and functions there are not Ma no Iro's. The `/theme` screen names the syntax theme in use and the key that turns it off.
- **Tokens the documentation does not list** (a few single-purpose accents such as the onboarding screen) keep the base preset's colours.
