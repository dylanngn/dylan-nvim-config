--[[ Editor Plugins ]] -- guess-indent, gitsigns, grug-far

-- guess-indent
require('guess-indent').setup {}

-- gitsigns
require('gitsigns').setup {
  signs = {
    add = { text = '+' },
    change = { text = '~' },
    delete = { text = '_' },
    topdelete = { text = '‾' },
    changedelete = { text = '~' },
  },
  signcolumn = true,
  numhl = false,
  linehl = false,
  word_diff = false,
  watch_gitdir = { follow_files = true },
  attach_to_untracked = true,
  current_line_blame = false,
  current_line_blame_opts = { virt_text = true, virt_text_pos = 'eol', delay = 1000 },
  sign_priority = 6,
  update_debounce = 100,
  status_formatter = nil,
  max_file_length = 40000,
  preview_config = { border = 'rounded', style = 'minimal', relative = 'cursor', row = 0, col = 1 },
  on_attach = function(bufnr)
    local gs = require 'gitsigns'
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc, silent = true })
    end

    -- Navigation
    map('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal { ']c', bang = true }
      else
        gs.nav_hunk 'next'
      end
    end, 'Next git hunk')
    map('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal { '[c', bang = true }
      else
        gs.nav_hunk 'prev'
      end
    end, 'Prev git hunk')

    -- Actions
    map('n', '<leader>hs', gs.stage_hunk, 'Stage hunk')
    map('n', '<leader>hr', gs.reset_hunk, 'Reset hunk')
    map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Stage hunk')
    map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Reset hunk')
    map('n', '<leader>hS', gs.stage_buffer, 'Stage buffer')
    map('n', '<leader>hR', gs.reset_buffer, 'Reset buffer')
    map('n', '<leader>hp', gs.preview_hunk, 'Preview hunk')
    map('n', '<leader>hi', gs.preview_hunk_inline, 'Preview hunk inline')
    map('n', '<leader>hb', function() gs.blame_line { full = true } end, 'Blame line')
    map('n', '<leader>hd', gs.diffthis, 'Diff against index')
    map('n', '<leader>hD', function() gs.diffthis '~' end, 'Diff against last commit')
    map('n', '<leader>hQ', function() gs.setqflist 'all' end, 'Quickfix all hunks (repo)')
    map('n', '<leader>hq', gs.setqflist, 'Quickfix hunks (buffer)')

    -- Toggles
    map('n', '<leader>tb', gs.toggle_current_line_blame, 'Toggle blame line')
    map('n', '<leader>tw', gs.toggle_word_diff, 'Toggle word diff')

    -- Text object
    map({ 'o', 'x' }, 'ih', gs.select_hunk, 'Inside hunk')
  end,
}

-- grug-far (search/replace)
require('grug-far').setup {
  windowCreationCommand = 'tabnew',
  keymaps = {
    replace = { n = '<leader>r' },
    qflist = { n = '<leader>q' },
    syncLocations = { n = '<leader>s' },
    syncLine = { n = '<leader>l' },
    close = { n = '<Esc>' },
    historyOpen = { n = '<leader>h' },
    historyAdd = { n = '<leader>a' },
    refresh = { n = '<leader>f' },
    openLocation = { n = '<CR>' },
    openNextLocation = { n = '<C-n>' },
    openPrevLocation = { n = '<C-p>' },
    gotoLocation = { n = 'g<CR>' },
    pickHistoryEntry = { n = '<CR>' },
    abort = { n = '<C-c>' },
  },
}