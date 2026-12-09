--[[ Options ]] -- see :help option-list

-- Line numbers
vim.o.number = true
vim.o.relativenumber = true

-- Mouse
vim.o.mouse = 'a'

-- Don't show mode (statusline shows it)
vim.o.showmode = false

-- Clipboard sync with OS (schedule to avoid startup delay)
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- Indent
vim.o.breakindent = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.smartindent = true

-- Undo persistence
vim.o.undofile = true

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Sign column always on (prevents layout shift)
vim.o.signcolumn = 'yes'

-- Faster completion
vim.o.updatetime = 250
vim.o.timeoutlen = 300

-- Splits
vim.o.splitright = true
vim.o.splitbelow = true

-- Whitespace display
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Live substitution preview
vim.o.inccommand = 'split'

-- Cursor line highlight
vim.o.cursorline = true

-- Scroll context
vim.o.scrolloff = 10

-- Confirm before quit with unsaved changes
vim.o.confirm = true

-- No swap (we have undofile + git)
vim.o.swapfile = false

-- Fold (treesitter-driven in treesitter.lua)
vim.o.foldmethod = 'expr'
vim.o.foldlevel = 99
vim.o.foldtext = ''

-- Statusline hosted by mini.statusline
vim.o.laststatus = 3
vim.o.cmdheight = 0

-- Better diff
vim.opt.diffopt:append 'linematch:60'

-- Virtual edit for block mode
vim.o.virtualedit = 'block'

-- No error bells
vim.o.errorbells = false
vim.o.visualbell = false

-- Terminal colors
vim.o.termguicolors = true

-- Spelling
vim.o.spelllang = 'en_us'

-- Grep
if vim.fn.executable 'rg' == 1 then
  vim.o.grepprg = 'rg --vimgrep --smart-case'
  vim.o.grepformat = '%f:%l:%c:%m'
end