# Ma no Iro for Visual Studio Code

間の色 Ma no Iro for [Visual Studio Code](https://code.visualstudio.com), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day). The same extension works in Cursor, VSCodium and any editor that reads Open VSX.

`package.json` and the two files in `themes/` are generated from `palette.json` by `tools/build.py`. Do not edit them; edit the templates in `templates/` and rebuild.

Install: see [INSTALL.md](INSTALL.md). Release steps: see [RELEASE.md](RELEASE.md).

## What is mapped

- **Syntax, markup, Markdown and diff** (SPEC 6.1 to 6.3 and 6.5) as TextMate scopes, and again as semantic token rules, so a language server refines the colours and never replaces them with another role.
- **Editor interface** (6.4): grounds, borders, line numbers, tabs, lists, buttons, badges, inputs, the cursor and the focus ring.
- **Highlights**: selection, word occurrences, search matches, diff and merge backgrounds use the `alpha.hex8` values, so decorations underneath stay visible and the result over `base` is the exact opaque colour (SPEC R10).
- **Diagnostics and debugging** (6.6), **the terminal** with all 16 ANSI colours (6.7), and **bracket pairs** in the four rainbow levels (6.8).

## What is not mapped, and why

- **Unused and unreachable code** (`dim`). VS Code fades unused code with an opacity value, not a colour, and the port writes no value that is not in `palette.json`. The editor's default fade stays.
- **Inline diagnostic text on `error_bg`, `warning_bg`, `info_bg`.** VS Code has no built-in inline diagnostics. The washes are used where VS Code does draw them: input validation and the problem peek header.
- **Scrollbar thumb.** It is `dim` and opaque, since `dim` has no alpha equivalent. Marks in the overview ruler are hidden where the thumb covers them.
- **Button hover.** The palette has one `home` colour and no hover step, so a primary button does not change on hover. The pointer and the focus ring are the cue.
- **Shadows.** `widget.shadow` and `scrollbar.shadow` are `mantle`, opaque, so nothing glows (SPEC R9).

## Check

Open every file in `samples/` in each flavor and compare with the role map. `samples/palette.ts` is the screenshot file.
