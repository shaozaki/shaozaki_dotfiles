return {
  {
    "Showwaiyan/antigravity.nvim",
    event = "VeryLazy",
    keys = {
      { "<leader>aa", "<cmd>AntigravityAsk<cr>", desc = "Ask Antigravity (Normal Mode)" },
      { "<leader>aa", ":AntigravityAsk ", mode = "v", desc = "Ask Antigravity (Visual Selection)" },
      { "<leader>as", "<cmd>AntigravitySelect<cr>", desc = "Select Preset Prompt (Normal Mode)" },
      { "<leader>as", ":AntigravitySelect<cr>", mode = "v", desc = "Select Preset Prompt (Visual Selection)" },
      { "<leader>at", "<cmd>AntigravityToggle<cr>", desc = "Toggle Antigravity Terminal" },
    },
    config = function()
      require("antigravity").setup({
        cmd = "agy",
        disable_links = false,
        ask = {
          split = "right",
          width = 0.4,
        },
        mappings = {
          scroll_up = "<C-u>",
          scroll_down = "<C-d>",
        },
      })
    end,
  },
}
