 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#161616',
    base01 = '#262626',
    base02 = '#303030',
    base03 = '#636363',
    base04 = '#dfdfe0',
    base05 = '#f2f4f8',
    base06 = '#f2f4f8',
    base07 = '#f2f4f8',
    base08 = '#ee5396',
    base09 = '#33b1ff',
    base0A = '#be95ff',
    base0B = '#78a9ff',
    base0C = '#80ceff',
    base0D = '#80aeff',
    base0E = '#b180ff',
    base0F = '#d0b3ff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2f4f8',          bg = '#161616' })
  hi('TelescopeBorder',         { fg = '#636363',             bg = '#161616' })
  hi('TelescopePromptNormal',   { fg = '#f2f4f8',          bg = '#161616' })
  hi('TelescopePromptBorder',   { fg = '#636363',             bg = '#161616' })
  hi('TelescopePromptPrefix',   { fg = '#78a9ff',             bg = '#161616' })
  hi('TelescopePromptCounter',  { fg = '#dfdfe0',  bg = '#161616' })
  hi('TelescopePromptTitle',    { fg = '#161616',             bg = '#78a9ff' })
  hi('TelescopePreviewTitle',   { fg = '#161616',             bg = '#be95ff' })
  hi('TelescopeResultsTitle',   { fg = '#161616',             bg = '#33b1ff' })
  hi('TelescopeSelection',      { fg = '#f2f4f8',          bg = '#303030' })
  hi('TelescopeSelectionCaret', { fg = '#78a9ff',             bg = '#303030' })
  hi('TelescopeMatching',       { fg = '#78a9ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2f4f8',          bg = '#161616' })
  hi('MiniPickBorder',         { fg = '#636363',             bg = '#161616' })
  hi('MiniPickPrompt',   { fg = '#f2f4f8',          bg = '#161616' })
  hi('MiniPickPromptPrefix',   { fg = '#78a9ff',             bg = '#161616' })
  hi('MiniPickBorderText',    { fg = '#161616',             bg = '#78a9ff' })
  hi('MiniPickMatchCurrent',      { fg = '#f2f4f8',          bg = '#303030' })
  hi('MiniPickPromptCaret', { fg = '#78a9ff',             bg = '#303030' })
  hi('MiniPickMatchRanges',       { fg = '#78a9ff',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
