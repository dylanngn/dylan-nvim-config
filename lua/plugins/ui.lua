--[[ UI Plugins ]] -- onedark, mini.statusline/tabline, which-key, todo-comments, fidget

-- Colorscheme: One Dark (Atom-inspired)
require('onedark').setup {
  style = 'darker',    -- dark, darker, cool, deep, warm, warmer, light
  transparent = false,
  term_colors = true,
  ending_tildes = false,
  cmp_itemkind_reverse = false,
  code_style = {
    comments = 'italic',
    keywords = 'none',
    functions = 'none',
    strings = 'none',
    variables = 'none',
  },
  lualine = {
    transparent = false,
  },
  colors = {
    -- Custom overrides if needed
    -- bg0 = '#1e2127',
    -- fg = '#abb2bf',
  },
  highlights = {
    -- Custom highlights
    -- CursorLine = { bg = '#2c313a' },
  },
}
vim.cmd.colorscheme 'onedark'

-- mini.nvim: icons, statusline, tabline, ai, surround, pairs
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  MiniIcons.mock_nvim_web_devicons()
end

require('mini.statusline').setup {
  use_icons = vim.g.have_nerd_font,
  content = {
    active = function()
      local mode, mode_hl = MiniStatusline.section_mode { trunc_width = 120 }
      local git = MiniStatusline.section_git { trunc_width = 40 }
      local diff = MiniStatusline.section_diff { trunc_width = 75 }
      local diagnostics = MiniStatusline.section_diagnostics { trunc_width = 75 }
      local lsp = MiniStatusline.section_lsp { trunc_width = 75 }
      local filename = MiniStatusline.section_filename { trunc_width = 140 }
      local fileinfo = MiniStatusline.section_fileinfo { trunc_width = 120 }
      local location = MiniStatusline.section_location { trunc_width = 75 }
      local search = MiniStatusline.section_searchcount { trunc_width = 75 }

      return MiniStatusline.combine_groups {
        { hl = mode_hl, strings = { mode } },
        { hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics, lsp } },
        '%<', -- truncation point
        { hl = 'MiniStatuslineFilename', strings = { filename } },
        '%=', -- right align
        { hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
        { hl = 'MiniStatuslineModeNormal', strings = { location, search } },
      }
    end,
  },
}

require('mini.tabline').setup {
  show_icons = vim.g.have_nerd_font,
  tabpage_section = 'right',
}

require('mini.ai').setup {
  n_lines = 500,
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
    around_last = 'aA',
    inside_last = 'iI',
  },
}

require('mini.surround').setup {
  mappings = {
    add = 'sa',
    delete = 'sd',
    find = 'sf',
    find_left = 'sF',
    highlight = 'sh',
    replace = 'sr',
    update_n_lines = 'sn',
  },
}

require('mini.pairs').setup()

-- which-key
require('which-key').setup {
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
  spec = {
    { '<leader>s', group = '[S]earch/Session', mode = { 'n', 'v' } },
    { '<leader>t', group = '[T]oggle' },
    { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
    { '<leader>g', group = '[G]it' },
    { '<leader>f', group = '[F]ind / Format' },
    { 'gr', group = 'LSP Actions', mode = { 'n' } },
    { '<leader>c', group = '[C]ode' },
  },
}

-- todo-comments
require('todo-comments').setup {
  signs = false,
  highlight = { pattern = [[.*<(KEYWORDS)\s*:]] },
  keywords = {
    FIX = { icon = ' ', color = 'error', alt = { 'FIXME', 'BUG', 'FIXIT', 'ISSUE' } },
    TODO = { icon = ' ', color = 'info' },
    HACK = { icon = ' ', color = 'warning' },
    WARN = { icon = ' ', color = 'warning', alt = { 'WARNING', 'XXX' } },
    PERF = { icon = ' ', color = 'hint', alt = { 'OPTIM', 'PERFORMANCE' } },
    NOTE = { icon = ' ', color = 'hint', alt = { 'INFO' } },
    TEST = { icon = '⏲ ', color = 'test', alt = { 'TESTING', 'PASSED', 'FAILED' } },
  },
}

-- fidget (LSP progress)
require('fidget').setup {
  notification = {
    window = { winblend = 0, border = 'rounded' },
  },
}