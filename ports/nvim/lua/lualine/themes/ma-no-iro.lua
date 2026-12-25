-- Ma no Iro for lualine. Follows the flavor that is loaded.
--
-- The mode section is the home colour in every mode (SPEC R3): the mode is
-- told by its name, not by a change of hue.

local name = vim.g.colors_name or ""
local key = name:match("^ma%-no%-iro%-(%a+)$")
local c = require("ma-no-iro").palette(key).colors

local mode = {
  a = { fg = c.on_accent, bg = c.home, gui = "bold" },
  b = { fg = c.text, bg = c.surface },
  c = { fg = c.subtle, bg = c.mantle },
}

return {
  normal = mode,
  insert = mode,
  visual = mode,
  replace = mode,
  command = mode,
  terminal = mode,
  inactive = {
    a = { fg = c.muted, bg = c.mantle },
    b = { fg = c.muted, bg = c.mantle },
    c = { fg = c.muted, bg = c.mantle },
  },
}
