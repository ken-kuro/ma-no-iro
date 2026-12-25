# Install Ma no Iro for Neovim

Needs Neovim 0.10 or later and a terminal with true colour.

The port lives in the `ports/nvim` directory of the repository, so the plugin manager has to add that subdirectory to the runtime path.

## lazy.nvim

```lua
{
  "ken-kuro/ma-no-iro",
  lazy = false,
  priority = 1000,
  config = function(plugin)
    vim.opt.rtp:append(plugin.dir .. "/ports/nvim")
    vim.cmd.colorscheme("ma-no-iro")
  end,
}
```

## vim-plug

```vim
Plug 'ken-kuro/ma-no-iro', { 'rtp': 'ports/nvim' }
colorscheme ma-no-iro
```

## By hand

```sh
git clone https://github.com/ken-kuro/ma-no-iro ~/.local/share/ma-no-iro
```

```lua
vim.opt.rtp:append(vim.fn.expand("~/.local/share/ma-no-iro/ports/nvim"))
vim.cmd.colorscheme("ma-no-iro")
```

## Choose the flavor

| Command | Flavor |
| --- | --- |
| `:colorscheme ma-no-iro` | follows `'background'`: Kuromurasaki when dark, Byakuroku when light |
| `:colorscheme ma-no-iro-kuromurasaki` | night |
| `:colorscheme ma-no-iro-byakuroku` | day |

With `ma-no-iro`, `:set background=light` and `:set background=dark` switch between the two.

## lualine

```lua
require("lualine").setup({ options = { theme = "ma-no-iro" } })
```

Set it up after the colorscheme is loaded, so it picks the right flavor.
