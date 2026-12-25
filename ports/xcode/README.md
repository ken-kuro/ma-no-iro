# Ma no Iro for Xcode

間の色 Ma no Iro for [Xcode](https://developer.apple.com/xcode/), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day).

The two `.xccolortheme` files in `themes/` are generated from `palette.json` by `tools/build.py`. Do not edit them; edit `templates/theme.xccolortheme.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

## What is mapped

- **Syntax** (SPEC 6.1): keywords and preprocessor `keyword`; function declarations, calls and macros `function`; types and classes `type`; strings and characters `string`; numbers, constants and attributes `special`; variables and plain text `text`; comments `muted`, italic.
- **Editor:** background `base`, current line `hl_low`, selection `hl_high`, invisibles `dim`, insertion point `seed`.
- **Console:** `base` and `text`, the debugger prompt in `home`, the insertion point in `seed`.
- **Documentation markup:** headings `keyword`, links `blue`, inline code `string`.
- **Scrollbar markers:** errors, conflicts and breakpoints `red`, warnings and runtime issues `yellow`, analyzer and diffs `blue`.

## Where Xcode differs from the role map

- **A theme is the editor and console only.** The navigator, toolbar and tab bar follow the system appearance and cannot be themed.
- **Project and system symbols share a colour.** Xcode separates "your" functions and types from the system's; Ma no Iro gives a role one colour wherever it comes from.
- **Operators and punctuation** are `text`. Xcode has no separate colour for them.
- **Colour space.** Xcode reads these values without a declared colour space, so colours may differ slightly from the same hex in a browser.
- **Fonts.** The theme sets SF Mono at 12 pt, with the italic face for comments, doc comments and attributes. Changing the font in Xcode's settings keeps the colours.
