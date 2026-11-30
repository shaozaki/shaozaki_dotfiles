return {
{
  "jvgrootveld/telescope-zoxide",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("telescope").load_extension("zoxide")
  end,
},
}
