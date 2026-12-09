--[[ Keymaps ]] -- see :help vim.keymap.set()

local map = function(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { desc = desc, silent = true })
end

-- ===================================================================
-- General
-- ===================================================================
map('n', '<Esc>', '<cmd>nohlsearch<CR>', 'Clear search highlight')
map('n', '<leader>q', vim.diagnostic.setloclist, 'Diagnostic quickfix list')
map('t', '<Esc><Esc>', '<C-\\><C-n>', 'Exit terminal mode')

-- Window navigation
map('n', '<C-h>', '<C-w><C-h>', 'Focus left window')
map('n', '<C-l>', '<C-w><C-l>', 'Focus right window')
map('n', '<C-j>', '<C-w><C-j>', 'Focus lower window')
map('n', '<C-k>', '<C-w><C-k>', 'Focus upper window')

-- Buffer navigation
map('n', '<S-h>', '<cmd>bprevious<CR>', 'Previous buffer')
map('n', '<S-l>', '<cmd>bnext<CR>', 'Next buffer')
map('n', '<leader>bd', '<cmd>bdelete<CR>', 'Delete buffer')

-- Better indent in visual mode
map('v', '<', '<gv', 'Indent left')
map('v', '>', '>gv', 'Indent right')

-- Move lines
map('n', '<A-j>', '<cmd>m .+1<CR>==', 'Move line down')
map('n', '<A-k>', '<cmd>m .-2<CR>==', 'Move line up')
map('v', '<A-j>', ":m '>+1<CR>gv=gv", 'Move selection down')
map('v', '<A-k>', ":m '<-2<CR>gv=gv", 'Move selection up')

-- ===================================================================
-- Snacks picker (loaded via plugins/snacks.lua)
-- Prefix: <leader>f = find, <leader>s = search
-- ===================================================================
-- Handled in snacks.lua with which-key groups

-- ===================================================================
-- Git (gitsigns)
-- Prefix: <leader>h = hunk
-- ===================================================================
-- Handled in editor.lua gitsigns on_attach

-- ===================================================================
-- LSP (built-in + telescope-free)
-- gr* maps are built-in since 0.11: gd, grn, gra, gri, grr, grt, gO, K
-- ===================================================================
map('n', '<leader>rn', vim.lsp.buf.rename, 'LSP: Rename')
map('n', '<leader>ca', vim.lsp.buf.code_action, 'LSP: Code Action')
map('n', '<leader>f', function() require('conform').format { async = true, lsp_format = 'fallback' } end, 'Format buffer')
map('v', '<leader>f', function() require('conform').format { async = true, lsp_format = 'fallback' } end, 'Format selection')

-- ===================================================================
-- Toggles (Snacks.toggle)
-- Prefix: <leader>t
-- ===================================================================
-- Handled in snacks.lua

-- ===================================================================
-- Search/Replace (grug-far)
-- ===================================================================
map('n', '<leader>sr', function() require('grug-far').open { transient = true } end, 'Search/Replace (project)')
map('n', '<leader>sR', function() require('grug-far').open { prefills = { paths = vim.fn.expand '%' } } end, 'Search/Replace (current file)')
map('v', '<leader>sr', function()
  local grug = require 'grug-far'
  local text = vim.fn.getregion(vim.fn.getpos '.', vim.fn.getpos 'v', { type = vim.fn.mode() })
  grug.open { transient = true, prefills = { search = text } }
end, 'Search/Replace (visual selection)')

-- ===================================================================
-- Which-key groups (defined in plugins/ui.lua)
-- <leader>s = Search, <leader>t = Toggle, <leader>h = Git Hunk, <leader>g = Git
-- ===================================================================