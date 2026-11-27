 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#1b1110',
    base01 = '#281d1c',
    base02 = '#332726',
    base03 = '#a68a89',
    base04 = '#debfbe',
    base05 = '#f3dedc',
    base06 = '#f3dedc',
    base07 = '#f3dedc',
    base08 = '#ffb4ab',
    base09 = '#f9bd3d',
    base0A = '#ffb3b0',
    base0B = '#ffb3b0',
    base0C = '#f9bd3d',
    base0D = '#ffb3b0',
    base0E = '#ffb3b0',
    base0F = '#ffdad8',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3dedc',          bg = '#1b1110' })
  hi('TelescopeBorder',         { fg = '#a68a89',             bg = '#1b1110' })
  hi('TelescopePromptNormal',   { fg = '#f3dedc',          bg = '#1b1110' })
  hi('TelescopePromptBorder',   { fg = '#a68a89',             bg = '#1b1110' })
  hi('TelescopePromptPrefix',   { fg = '#ffb3b0',             bg = '#1b1110' })
  hi('TelescopePromptCounter',  { fg = '#debfbe',  bg = '#1b1110' })
  hi('TelescopePromptTitle',    { fg = '#1b1110',             bg = '#ffb3b0' })
  hi('TelescopePreviewTitle',   { fg = '#1b1110',             bg = '#ffb3b0' })
  hi('TelescopeResultsTitle',   { fg = '#1b1110',             bg = '#f9bd3d' })
  hi('TelescopeSelection',      { fg = '#f3dedc',          bg = '#332726' })
  hi('TelescopeSelectionCaret', { fg = '#ffb3b0',             bg = '#332726' })
  hi('TelescopeMatching',       { fg = '#ffb3b0',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3dedc',          bg = '#1b1110' })
  hi('MiniPickBorder',         { fg = '#a68a89',             bg = '#1b1110' })
  hi('MiniPickPrompt',   { fg = '#f3dedc',          bg = '#1b1110' })
  hi('MiniPickPromptPrefix',   { fg = '#ffb3b0',             bg = '#1b1110' })
  hi('MiniPickBorderText',    { fg = '#1b1110',             bg = '#ffb3b0' })
  hi('MiniPickMatchCurrent',      { fg = '#f3dedc',          bg = '#332726' })
  hi('MiniPickPromptCaret', { fg = '#ffb3b0',             bg = '#332726' })
  hi('MiniPickMatchRanges',       { fg = '#ffb3b0',             bold = true })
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
