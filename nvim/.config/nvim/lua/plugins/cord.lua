require('cord').setup {
  text = {
    editing = function(opts)
      local text = string.format('Editing %s:%d:%d', opts.filename, opts.cursor_line, opts.cursor_char)
      if vim.bo.modified then
        text = text .. ' [+]'
      end
      return text
    end,
    workspace = function(opts) return 'Project: ' .. opts.workspace end,
    terminal = function(opts) return 'In a terminal (' .. opts.name .. ')' end,
  },
  buttons = {
    {
      label = "My dotfiles",
      url = "https://github.com/santiagohernandezs/dotfiles"
    }
  },
  hooks = {
    post_activity = function(opts, activity)
      local v = vim.version()
      activity.assets.small_text = string.format('Neovim %d.%d.%d', v.major, v.minor, v.patch)
    end,
  },
}
