return {
  {
    'vyfor/cord.nvim',
    event = 'VeryLazy',
    build = ':Cord update',
    opts = {
      display = {
        theme = 'catppuccin',
        flavor = 'dark', -- Pilihan: 'dark', 'light', atau 'accent'
      },
    },
  },
}
