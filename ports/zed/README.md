# Ma no Iro for Zed

間の色 Ma no Iro for [Zed](https://zed.dev), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day).

`themes/ma-no-iro.json` is one theme family holding both flavors. It is generated from `palette.json` by `tools/build.py`. Do not edit it; edit `templates/ma-no-iro.json.j2` and rebuild.

Install: see [INSTALL.md](INSTALL.md).

## What is mapped

- **Syntax, markup and Markdown** (SPEC 6.1 to 6.3) through Zed's syntax keys, with italics for comments, parameters, instance words, lifetimes and attributes, and bold for headings.
- **Editor interface** (6.4): grounds, borders, tabs, panels, line numbers, indent and wrap guides, the cursor and the focus ring.
- **Highlights** use the `alpha.hex8` values, since Zed draws them over the text (SPEC R10): selection, word occurrences, search matches, diff hunks, word-level diffs and conflict regions.
- **Diff and version control** (6.5), **diagnostics and debugging** (6.6), **the terminal** (6.7) and **bracket pairs** in the four rainbow levels (6.8, the `accents` list).
- **Vim and Helix mode labels** are `home` in every mode (SPEC R3).

## Where Zed differs from the role map

- **Current search match.** Zed has no border for it, so it is the `search_current` wash without the seed outline.
- **Matching bracket.** A background, not a border: `hl_high`.
- **Underline.** A syntax style in Zed has no underline, so links and URLs keep their colour (`blue`, `muted`) without it.
- **Dim terminal colours.** The palette has no dim step, so each `dim_*` colour is its normal colour.
- **Scrollbar thumb.** It is `dim` and opaque, since `dim` has no alpha equivalent.
- **Collaborators.** The local cursor is the seed. Other players take `keyword`, `blue`, `cyan`, `yellow`, `red`, `special` and `string`, and all share the grey `hl_med` selection, since the palette has no tinted selections.
- **Inlay hints** are `muted`, like comments. Diagnostic hints stay `cyan`.
- **Status borders** are `overlay`. A diagnostic is told by its icon and text colour, not by a coloured frame.

## Check

Open every file in `samples/` in each flavor and compare with the role map.
