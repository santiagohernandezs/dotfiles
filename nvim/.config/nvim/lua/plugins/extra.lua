-- Color Scheme
vim.cmd("colorscheme vague")

vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  command = "colorscheme matugen",
})

-- Gitsigns
require("gitsigns").setup()

-- Cord
-- require('cord').setup {
--   text = {
--     editing = function(opts)
--       local text = string.format('Editing %s:%d:%d', opts.filename, opts.cursor_line, opts.cursor_char)
--       if vim.bo.modified then
--         text = text .. ' [+]'
--       end
--       return text
--     end,
--     workspace = function(opts) return 'Project: ' .. opts.workspace end,
--     terminal = function(opts) return 'In a terminal (' .. opts.name .. ')' end,
--   },
--   buttons = {
--     {
--       label = "My dotfiles",
--       url = "https://github.com/santiagohernandezs/dotfiles"
--     }
--   },
--   hooks = {
--     post_activity = function(opts, activity)
--       local v = vim.version()
--       activity.assets.small_text = string.format('Neovim %d.%d.%d', v.major, v.minor, v.patch)
--     end,
--   },
-- }

-- Fzflua
require("fzf-lua").setup {}

-- Mini
require('mini.icons').setup()

-- Blink
local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup({
  keymap = {
    preset = 'none',
    ['<C-Space>'] = { 'show' },
    ['kj'] = { 'hide' },
    ['<C-h>'] = { 'select_and_accept' },
    ['<A-k>'] = { 'select_prev', 'fallback' },
    ['<A-j>'] = { 'select_next', 'fallback' },
  }
})

require("oil").setup({
  view_options = {
    show_hidden = true,
  }
})
