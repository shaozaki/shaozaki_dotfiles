-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "carbonfox",
  transparency = true,

  -- hl_override = {
  --   Comment = { italic = true },
  --   ["@comment"] = { italic = true },
  -- },
}

-- M.nvdash = { load_on_startup = true }

M.ui = {
  -- tabufline = {
  --   lazyload = false
  -- },
  statusline = {
    theme = vim.g.vscode and "minimal" or "default",
    separator_style = vim.g.vscode and "block" or "default",
    order = vim.g.vscode and { "mode_no_icon" } or nil,
    modules = {
      mode_no_icon = function()
        local modes = {
          ["n"] = "NORMAL",
          ["no"] = "NORMAL",
          ["v"] = "VISUAL",
          ["V"] = "V-LINE",
          ["\22"] = "V-BLOCK",
          ["i"] = "INSERT",
          ["ic"] = "INSERT",
          ["R"] = "REPLACE",
          ["c"] = "COMMAND",
          ["t"] = "TERMINAL",
        }
        local m = vim.api.nvim_get_mode().mode
        return " " .. (modes[m] or m) .. " "
      end,
    },
  },
}

return M
