# Ma no Iro for Neovim

間の色 Ma no Iro for [Neovim](https://neovim.io), in both flavors: 黒紫 Kuromurasaki (night) and 白緑 Byakuroku (day). Needs Neovim 0.10 or later.

`lua/ma-no-iro/palette.lua` is generated from `palette.json` by `tools/build.py`. Do not edit it. The highlight groups in `lua/ma-no-iro/groups.lua` are written by hand and name tokens only; they hold no colour values.

Install: see [INSTALL.md](INSTALL.md).

## What is mapped

- **Syntax** (SPEC 6.1) three times over: the legacy groups (`Comment`, `Function`, ...), tree-sitter captures (`@keyword`, `@function`, `@variable.parameter`, ...) and LSP semantic tokens (`@lsp.type.*`). Semantic tokens refine a role and never move a token to another one.
- **Markup, data and Markdown** (6.2, 6.3) through the `@tag.*` and `@markup.*` captures.
- **Editor interface** (6.4), **diff** (6.5), **diagnostics and debugging** (6.6), and the 16 terminal colours for `:terminal` (6.7).
- **Integrations:** gitsigns, telescope, nvim-cmp, blink.cmp, which-key, nvim-dap signs, and a lualine theme named `ma-no-iro`. For LazyVim: snacks (picker, explorer, dashboard, indent, notifier), bufferline, noice, flash, mini.icons, trouble, todo-comments, treesitter-context, and the lazy and mason windows.

## Where Neovim differs from the role map

- **Current search match.** Neovim cannot draw a border on a match, so `CurSearch` is a `seed` background with `base` text, the fallback in SPEC 6.9.
- **Matching bracket.** No border here either: `MatchParen` is `home`, bold, on `hl_med`.
- **Selection and word highlights** are opaque. Neovim draws them under the text, so the alpha equivalents are not needed.
- **Markdown heading markers** (`muted`). The Markdown parser captures the `#` together with the heading, so the marker takes the heading's colour.
- **Component tags** (`type`). Whether a capitalised JSX tag gets its own capture depends on the installed queries; where it does not, it is a tag, `keyword`.
- **TOML section headers** (`keyword`) rely on the parser capturing table names as `@type`; where it captures them as properties they are `text`.
- **File-type icons** (mini.icons) have nine hue groups and the palette has six hues. Orange takes `yellow_text`, and the green group takes `cyan`, so green stays with functions and added lines (SPEC R6).
- **Rainbow levels** (6.8) are not set. Neovim has no built-in bracket pair colouring.
- **The lualine mode section** is `home` in every mode (SPEC R3). The mode is told by its name, not by a change of hue.
- **Cursor colour** applies where the terminal lets Neovim set it (`guicursor` with the `Cursor` group). Otherwise the terminal's own cursor colour is used; the Ghostty port sets it to the seed.

## Options

```lua
require("ma-no-iro").setup({
  italics = true, -- false drops every italic; no colour is swapped in
})
```

To read the palette from your own config:

```lua
local c = require("ma-no-iro").palette().colors -- the loaded flavor
local night = require("ma-no-iro").palette("kuromurasaki").colors
```

## Check

Open every file in `samples/` in each flavor and compare with the role map. `:Inspect` on a token shows which groups colour it.
