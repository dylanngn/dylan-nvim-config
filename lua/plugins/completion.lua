--[[ Completion ]] -- blink.cmp + LuaSnip + friendly-snippets

-- LuaSnip
require('luasnip').setup {
  history = true,
  updateevents = 'TextChanged,TextChangedI',
  enable_autosnippets = true,
  region_check_events = 'InsertEnter',
  delete_check_events = 'InsertLeave',
}

-- Load friendly-snippets
require('luasnip.loaders.from_vscode').lazy_load()

-- blink.cmp
require('blink.cmp').setup {
  keymap = {
    preset = 'default',
    ['<C-y>'] = { 'select_and_accept' },
    ['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
    ['<C-e>'] = { 'hide' },
    ['<C-k>'] = { 'show_signature', 'hide_signature', 'fallback' },
  },

  appearance = {
    nerd_font_variant = 'mono',
  },

  completion = {
    accept = { auto_brackets = { enabled = true } },
    documentation = {
      auto_show = false,
      auto_show_delay_ms = 500,
      window = { border = 'rounded' },
    },
    ghost_text = { enabled = false },
    menu = {
      border = 'rounded',
      draw = {
        columns = {
          { 'label', 'label_description', gap = 1 },
          { 'kind_icon', 'kind', gap = 1 },
        },
      },
    },
  },

  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
    providers = {
      lsp = { fallbacks = {} },
      path = { opts = { trailing_slash = false } },
      snippets = { opts = { use_show_condition = false } },
      buffer = { opts = { get_bufnrs = function() return vim.api.nvim_list_bufs() end } },
    },
  },

  snippets = { preset = 'luasnip' },

  fuzzy = { implementation = 'lua' },

  signature = {
    enabled = true,
    window = { border = 'rounded' },
  },

  cmdline = {
    enabled = true,
    completion = { menu = { auto_show = true } },
  },
}

-- Blink capabilities are merged in lsp.lua after all server configs are defined