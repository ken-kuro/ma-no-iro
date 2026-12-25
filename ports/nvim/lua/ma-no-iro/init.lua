-- Ma no Iro for Neovim.
--
--   :colorscheme ma-no-iro                follows 'background'
--   :colorscheme ma-no-iro-kuromurasaki   night
--   :colorscheme ma-no-iro-byakuroku      day
--
-- Optional, before :colorscheme:
--   require("ma-no-iro").setup({ italics = false })

local M = {}

M.options = {
  -- Italics carry meaning (comments, parameters, instance words, type
  -- parameters, decorators). Without them the style is dropped and no colour
  -- is swapped in (SPEC 6.9).
  italics = true,
}

function M.setup(opts)
  M.options = vim.tbl_extend("force", M.options, opts or {})
end

--- The palette of one flavor: { id, name, appearance, colors, ansi }.
--- With no key, the flavor that matches 'background'.
function M.palette(key)
  key = key or (vim.o.background == "light" and "byakuroku" or "kuromurasaki")
  local flavor = require("ma-no-iro.palette")[key]
  if not flavor then
    error(("ma-no-iro: unknown flavor %q (kuromurasaki or byakuroku)"):format(tostring(key)))
  end
  return flavor
end

--- Apply a flavor. `colors_name` is what :colorscheme reports; it defaults to
--- the flavor's id.
function M.load(key, colors_name)
  local flavor = M.palette(key)

  if vim.g.colors_name then
    vim.cmd("highlight clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  if vim.o.background ~= flavor.appearance then
    vim.o.background = flavor.appearance
  end
  vim.g.colors_name = colors_name or flavor.id

  local groups = require("ma-no-iro.groups")(flavor.colors)
  for name, spec in pairs(groups) do
    if not M.options.italics and spec.italic then
      spec = vim.tbl_extend("force", spec, { italic = false })
    end
    vim.api.nvim_set_hl(0, name, spec)
  end

  for index, colour in ipairs(flavor.ansi) do
    vim.g["terminal_color_" .. (index - 1)] = colour
  end
end

return M
