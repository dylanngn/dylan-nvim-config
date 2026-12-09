--[[ Snacks.nvim ]] -- picker, explorer, dashboard, terminal, notifier, indent, bigfile, words, zen, lazygit, gitbrowse

-- SSH-safe: disable animations, images, scroll smoothing
local ssh = vim.env.SSH_TTY ~= nil or vim.env.TERM_PROGRAM == 'ghostty'

require('snacks').setup {
  -- Core
  bigfile = { enabled = true, size = 10 * 1024 * 1024 }, -- 10MB
  quickfile = { enabled = true },
  bufdelete = { enabled = true },

  -- UI
  dashboard = {
    enabled = true,
    preset = {
      keys = {
        { icon = ' ', key = 'f', desc = 'Find File', action = ":lua Snacks.picker.files()" },
        { icon = ' ', key = 'n', desc = 'New File', action = ':ene | startinsert' },
        { icon = ' ', key = 'g', desc = 'Find Text', action = ":lua Snacks.picker.grep()" },
        { icon = ' ', key = 'r', desc = 'Recent Files', action = ":lua Snacks.picker.recent()" },
        { icon = ' ', key = 'c', desc = 'Config', action = ":lua Snacks.picker.files({ cwd = vim.fn.stdpath('config') })" },
        { icon = ' ', key = 's', desc = 'Restore Session', action = ':lua Snacks.profiler.resume()' },
        { icon = '󰒲 ', key = 'L', desc = 'Lazy', action = ':Lazy' },
        { icon = ' ', key = 'q', desc = 'Quit', action = ':qa' },
      },
    },
    sections = {
      { section = 'header' },
      { section = 'keys', gap = 1, padding = 1 },
      -- startup section requires lazy.nvim; using vim.pack instead
      { section = 'terminal', cmd = 'fastfetch --logo none --logo-width 0 --logo-height 0 2>/dev/null || neofetch 2>/dev/null || echo "Neovim ready"', height = 10, padding = 1 },
    },
  },

  indent = {
    enabled = true,
    animate = { enabled = not ssh },
    scope = { enabled = not ssh },
  },

  input = { enabled = true, win = { border = 'rounded' } },

  notifier = {
    enabled = true,
    timeout = 3000,
    width = { min = 40, max = 0.4 },
    height = { min = 1, max = 0.6 },
    margin = { top = 1, right = 1, bottom = 1 },
    style = 'compact',
  },

  -- Picker (replaces telescope + fzf-lua + neo-tree)
  picker = {
    enabled = true,
    layout = {
      preset = 'default',
      layout = {
        box = 'horizontal',
        width = 0.85,
        height = 0.85,
        {
          box = 'vertical',
          border = 'rounded',
          width = 0.5,
          { win = 'input', height = 1, border = 'bottom' },
          { win = 'list', border = 'none' },
        },
        {
          win = 'preview',
          width = 0.5,
          border = 'rounded',
          title = '{preview}',
        },
      },
    },
    matcher = { frecency = true, smartcase = true },
    win = { input = { keys = { ['<c-/>'] = 'toggle_help' } } },
  },

  explorer = {
    enabled = true,
    replace_netrw = true,
    layout = { preset = 'sidebar', preview = false },
    actions = {
      open = function(picker, item)
        picker:close()
        if item.dir then
          Snacks.explorer { cwd = item.file }
        else
          vim.cmd.edit(item.file)
        end
      end,
    },
  },

  -- Terminal
  terminal = {
    enabled = true,
    win = { position = 'float', border = 'rounded', width = 0.85, height = 0.85 },
  },

  -- Words (LSP references)
  words = { enabled = true, debounce = 200 },

  -- Zen
  zen = { enabled = true, toggles = { dim = not ssh } },

  -- Lazygit
  lazygit = {
    enabled = true,
    configure = true,
    win = { border = 'rounded', width = 0.9, height = 0.9 },
  },

  -- Git browse
  gitbrowse = { enabled = true },

  -- Disable for SSH
  animate = { enabled = not ssh },
  scroll = { enabled = not ssh },
  image = { enabled = not ssh and vim.fn.executable 'kitty' == 1 },
  dim = { enabled = not ssh },
  scope = { enabled = false }, -- scope dimming can be heavy
}

-- Keymaps
local map = function(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { desc = desc, silent = true })
end

-- Top Pickers & Explorer
map('n', '<leader><space>', function() Snacks.picker.smart() end, 'Smart Find Files')
map('n', '<leader>,', function() Snacks.picker.buffers() end, 'Buffers')
map('n', '<leader>/', function() Snacks.picker.grep() end, 'Grep')
map('n', '<leader>:', function() Snacks.picker.command_history() end, 'Command History')
map('n', '<leader>n', function() Snacks.picker.notifications() end, 'Notification History')
map('n', '<leader>e', function() Snacks.explorer() end, 'File Explorer')

-- Find
map('n', '<leader>fb', function() Snacks.picker.buffers() end, 'Buffers')
map('n', '<leader>fc', function() Snacks.picker.files { cwd = vim.fn.stdpath 'config' } end, 'Find Config File')
map('n', '<leader>ff', function() Snacks.picker.files() end, 'Find Files')
map('n', '<leader>fg', function() Snacks.picker.git_files() end, 'Find Git Files')
map('n', '<leader>fp', function() Snacks.picker.projects() end, 'Projects')
map('n', '<leader>fr', function() Snacks.picker.recent() end, 'Recent Files')

-- Git
map('n', '<leader>gb', function() Snacks.picker.git_branches() end, 'Git Branches')
map('n', '<leader>gl', function() Snacks.picker.git_log() end, 'Git Log')
map('n', '<leader>gL', function() Snacks.picker.git_log_line() end, 'Git Log Line')
map('n', '<leader>gs', function() Snacks.picker.git_status() end, 'Git Status')
map('n', '<leader>gS', function() Snacks.picker.git_stash() end, 'Git Stash')
map('n', '<leader>gd', function() Snacks.picker.git_diff() end, 'Git Diff (Hunks)')
map('n', '<leader>gf', function() Snacks.picker.git_log_file() end, 'Git Log File')
map('n', '<leader>gg', function() Snacks.lazygit() end, 'Lazygit')
map('n', '<leader>gB', function() Snacks.gitbrowse() end, 'Git Browse')

-- Grep
map('n', '<leader>sb', function() Snacks.picker.lines() end, 'Buffer Lines')
map('n', '<leader>sB', function() Snacks.picker.grep_buffers() end, 'Grep Open Buffers')
map('n', '<leader>sg', function() Snacks.picker.grep() end, 'Grep')
map({ 'n', 'x' }, '<leader>sw', function() Snacks.picker.grep_word() end, 'Grep Word/Selection')

-- Search
map('n', '<leader>s"', function() Snacks.picker.registers() end, 'Registers')
map('n', '<leader>s/', function() Snacks.picker.search_history() end, 'Search History')
map('n', '<leader>sa', function() Snacks.picker.autocmds() end, 'Autocmds')
map('n', '<leader>sc', function() Snacks.picker.commands() end, 'Commands')
map('n', '<leader>sd', function() Snacks.picker.diagnostics() end, 'Diagnostics')
map('n', '<leader>sD', function() Snacks.picker.diagnostics_buffer() end, 'Buffer Diagnostics')
map('n', '<leader>sh', function() Snacks.picker.help() end, 'Help Pages')
map('n', '<leader>sH', function() Snacks.picker.highlights() end, 'Highlights')
map('n', '<leader>si', function() Snacks.picker.icons() end, 'Icons')
map('n', '<leader>sj', function() Snacks.picker.jumps() end, 'Jumps')
map('n', '<leader>sk', function() Snacks.picker.keymaps() end, 'Keymaps')
map('n', '<leader>sl', function() Snacks.picker.loclist() end, 'Location List')
map('n', '<leader>sm', function() Snacks.picker.marks() end, 'Marks')
map('n', '<leader>sM', function() Snacks.picker.man() end, 'Man Pages')
map('n', '<leader>sp', function() Snacks.picker.lazy() end, 'Plugin Spec')
map('n', '<leader>sq', function() Snacks.picker.qflist() end, 'Quickfix List')
map('n', '<leader>sR', function() Snacks.picker.resume() end, 'Resume Picker')
map('n', '<leader>su', function() Snacks.picker.undo() end, 'Undo History')
map('n', '<leader>uC', function() Snacks.picker.colorschemes() end, 'Colorschemes')

-- LSP (supplement built-in gr*)
map('n', 'gd', function() Snacks.picker.lsp_definitions() end, 'Goto Definition')
map('n', 'gD', function() Snacks.picker.lsp_declarations() end, 'Goto Declaration')
map('n', 'gr', function() Snacks.picker.lsp_references() end, 'References')
map('n', 'gI', function() Snacks.picker.lsp_implementations() end, 'Goto Implementation')
map('n', 'gy', function() Snacks.picker.lsp_type_definitions() end, 'Goto Type Definition')
map('n', '<leader>ss', function() Snacks.picker.lsp_symbols() end, 'LSP Symbols')
map('n', '<leader>sS', function() Snacks.picker.lsp_workspace_symbols() end, 'LSP Workspace Symbols')

-- Other
map('n', '<leader>z', function() Snacks.zen() end, 'Toggle Zen Mode')
map('n', '<leader>Z', function() Snacks.zen.zoom() end, 'Toggle Zoom')
map('n', '<leader>.', function() Snacks.scratch() end, 'Scratch Buffer')
map('n', '<leader>S', function() Snacks.scratch.select() end, 'Select Scratch Buffer')
map('n', '<leader>bd', function() Snacks.bufdelete() end, 'Delete Buffer')
map('n', '<leader>cR', function() Snacks.rename.rename_file() end, 'Rename File')
map('n', '<c-/>', function() Snacks.terminal() end, 'Toggle Terminal')
map('n', '<c-_>', function() Snacks.terminal() end, 'which_key_ignore')

-- LSP references navigation
map({ 'n', 't' }, ']]', function() Snacks.words.jump(vim.v.count1) end, 'Next Reference')
map({ 'n', 't' }, '[[', function() Snacks.words.jump(-vim.v.count1) end, 'Prev Reference')

-- Toggles (Snacks.toggle)
Snacks.toggle.option('spell', { name = 'Spelling' }):map '<leader>ts'
Snacks.toggle.option('wrap', { name = 'Wrap' }):map '<leader>tw'
Snacks.toggle.option('relativenumber', { name = 'Relative Number' }):map '<leader>tL'
Snacks.toggle.diagnostics():map '<leader>td'
Snacks.toggle.line_number():map '<leader>tl'
Snacks.toggle.option('conceallevel', { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map '<leader>tc'
Snacks.toggle.treesitter():map '<leader>tT'
Snacks.toggle.option('background', { off = 'light', on = 'dark', name = 'Dark Background' }):map '<leader>tb'
Snacks.toggle.inlay_hints():map '<leader>th'
Snacks.toggle.indent():map '<leader>tg'
Snacks.toggle.dim():map '<leader>tD'
Snacks.toggle.zen():map '<leader>tz'