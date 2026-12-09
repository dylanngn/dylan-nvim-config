--[[ Session Management ]] -- auto-session for project persistence

require('auto-session').setup {
  auto_session_enabled = true,
  auto_save_enabled = true,
  auto_restore_enabled = true,
  auto_session_suppress_dirs = { '~/', '~/Downloads', '/tmp' },
  auto_session_create_on_startup = true,
  session_lens = {
    theme = 'onedark',
    previewer = true,
  },
  bypass_session_save_file_types = { 'alpha', 'dashboard', 'Outline' },
  cwd_change_handling = {
    restore_upcoming_session = true,
    notify = true,
  },
}

-- Keymaps
local map = function(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { desc = desc, silent = true })
end

map('n', '<leader>ss', '<cmd>SessionSave<CR>', 'Save session')
map('n', '<leader>sr', '<cmd>SessionRestore<CR>', 'Restore session')
map('n', '<leader>sx', '<cmd>SessionDelete<CR>', 'Delete session')
map('n', '<leader>sl', '<cmd>SessionSearch<CR>', 'Search sessions')