--[[ Autocmds ]] -- see :help lua-guide-autocommands

-- Highlight on yank
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- Close certain filetypes with 'q'
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('close-with-q', { clear = true }),
  pattern = {
    'help', 'man', 'qf', 'lspinfo', 'checkhealth', 'grug-far', 'lazy', 'mason',
    'notify', 'snacks_dashboard', 'snacks_explorer', 'snacks_picker_list',
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set('n', 'q', '<cmd>close<CR>', { buffer = event.buf, silent = true, desc = 'Close window' })
  end,
})

-- Wrap in text/markdown
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('wrap-text', { clear = true }),
  pattern = { 'markdown', 'text', 'gitcommit', 'typst' },
  callback = function() vim.wo.wrap = true end,
})

-- Disable relative number in terminal
vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('terminal-settings', { clear = true }),
  callback = function()
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.wo.signcolumn = 'no'
  end,
})

-- Restore cursor position
vim.api.nvim_create_autocmd('BufReadPost', {
  group = vim.api.nvim_create_augroup('restore-cursor', { clear = true }),
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Auto-create directories on save
vim.api.nvim_create_autocmd('BufWritePre', {
  group = vim.api.nvim_create_augroup('auto-mkdir', { clear = true }),
  callback = function(event)
    if event.match:match '^%w%w+://' then return end
    local file = vim.uv.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ':p:h'), 'p')
  end,
})

-- Large file optimizations (handled by snacks.bigfile, but extra guard)
vim.api.nvim_create_autocmd('BufReadPre', {
  group = vim.api.nvim_create_augroup('large-file', { clear = true }),
  callback = function(args)
    local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
    if ok and stats and stats.size > 10 * 1024 * 1024 then -- 10MB
      vim.b[args.buf].large_file = true
      vim.bo[args.buf].syntax = 'off'
      vim.bo[args.buf].swapfile = false
      vim.bo[args.buf].undofile = false
      vim.wo.foldmethod = 'manual'
      vim.wo.cursorline = false
    end
  end,
})

-- Odoo: treat __manifest__.py as python, .xml as xml with emmet
vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
  group = vim.api.nvim_create_augroup('odoo-filetypes', { clear = true }),
  pattern = { '__manifest__.py', '__openerp__.py' },
  callback = function() vim.bo.filetype = 'python' end,
})

vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile' }, {
  group = vim.api.nvim_create_augroup('odoo-xml', { clear = true }),
  pattern = { '*.xml' },
  callback = function()
    -- Let treesitter handle xml; emmet LSP will attach for html/xml
  end,
})