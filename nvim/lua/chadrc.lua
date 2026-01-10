-- This file matches the NvUI 3.0 / NvChad v3.0 structure
---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "mountain",
  transparency = true,
  -- UI Highlighting must be inside base46 in v3.0
  hl_override = {
    NvdashAscii = {
      fg = "blue",
    },
    NvdashButton = {
      fg = "blue",
      bg = "black2",
    },
  },
}
M.nvdash = {
  load_on_startup = true,
  header = {
    
"╱╲╱╲  _______             ____   ____.__          ╱╲╱╲",
")╱)╱  ╲      ╲   ____  ___╲   ╲ ╱   ╱│__│ _____   )╱)╱",
"      ╱   │   ╲_╱ __ ╲╱  _ ╲   Y   ╱ │  │╱     ╲      ",
"     ╱    │    ╲  ___(  <_> )     ╱  │  │  Y Y  ╲     ",
"     ╲____│__  ╱╲___  >____╱ ╲___╱   │__│__│_│  ╱     ",
"             ╲╱     ╲╱                        ╲╱      ",
"                                                      ",
  buttons = {
    { "    Find File", "Spc f f", "Telescope find_files" },
    { "    Recent Files", "Spc f o", "Telescope oldfiles" },
    { "    Find Word", "Spc f w", "Telescope live_grep" },
    { "    Bookmarks", "Spc b m", "Telescope marks" },
    { "    Themes", "Spc t h", "lua require('nvchad.themes').open()" },
    { "    Mappings", "Spc c h", "NvCheatsheet" },
  },
  },
}
M.ui = {
  tabufline = {
    enabled = true,
    lazyload = false,
    order = { "treeOffset", "buffers", "tabs", "btns" }, -- NvUI 3.0 order
  },
  statusline = {
    theme = "minimal",
    -- separator_style = "round",
  }
}
--
-- M.telescope = {
--   defaults = {
--     layout_strategy = "vertical",
--   },
-- }
return M
