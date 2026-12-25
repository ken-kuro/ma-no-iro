# Ma no Iro for fish

間の色 Ma no Iro for the [fish shell](https://fishshell.com), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day). Needs fish 4.3 or later.

`themes/ma-no-iro.theme` is one file holding both flavors. fish picks Kuromurasaki on a dark terminal and Byakuroku on a light one, and switches when the terminal does. It is generated from `palette.json` by `tools/build.py`. Do not edit it; edit `templates/ma-no-iro.theme.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

A fish theme colours what you type at the prompt and the completion pager. Program output uses the terminal's ANSI colours, so pair this with a terminal port.

## What is mapped

| fish | Token |
| --- | --- |
| Commands, builtins, functions | `function` |
| Keywords (`if`, `for`, `end`) | `keyword` |
| Quoted strings | `string` |
| Escapes | `special` |
| Arguments, options | `text`; a valid path is underlined |
| Operators, redirections, `;` and `&` | `subtle` |
| Comments | `muted`, italic |
| Autosuggestions | `muted` |
| Errors, a failed status | `red` |
| Selection | `hl_high` background |
| History search match | `search` background |
| Working directory in the prompt | `blue` |
| Pager: the typed prefix | `home`, bold |
| Pager: selected row | `hl_high` background |

## Where fish differs from the role map

- **Autosuggestions and comments share `muted`.** The dimmer grey, `dim`, is below 3:1 on the ground, too faint for text that is read on every line. Comments are italic, which tells them apart.
- **Current search match with a seed outline.** fish has one search highlight and no outline, so it is the `search` wash.
- **An unknown terminal gets Kuromurasaki.** When the terminal does not report its appearance, fish uses the `[unknown]` section, which is the night flavor.
