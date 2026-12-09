--[[ Plugin bootstrap ]] -- vim.pack (Neovim 0.12+)

-- Helper for GitHub repos
local gh = function(repo) return 'https://github.com/' .. repo end

-- Plugin specs: { src = url, version = tag/range/branch, name = dir }
local plugins = {
  -- UI / Core UX
  { src = gh 'navarasu/onedark.nvim' },
  { src = gh 'folke/which-key.nvim' },
  { src = gh 'folke/todo-comments.nvim' },
  { src = gh 'folke/snacks.nvim' },
  { src = gh 'nvim-mini/mini.nvim' },
  { src = gh 'lewis6991/gitsigns.nvim' },
  { src = gh 'NMAC427/guess-indent.nvim' },
  { src = gh 'j-hui/fidget.nvim' },

  -- Editor enhancements
  { src = gh 'MagicDuck/grug-far.nvim' },

  -- LSP / Format / Lint
  { src = gh 'neovim/nvim-lspconfig' },
  { src = gh 'mason-org/mason.nvim' },
  { src = gh 'mason-org/mason-lspconfig.nvim' },
  { src = gh 'WhoIsSethDaniel/mason-tool-installer.nvim' },
  { src = gh 'stevearc/conform.nvim' },
  { src = gh 'mfussenegger/nvim-lint' },

  -- Completion
  { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' },
  { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' },
  { src = gh 'rafamadriz/friendly-snippets' },

  -- Treesitter
  { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' },

  -- Session management
  { src = gh 'rmagatti/auto-session' },
}

-- Install all plugins
vim.pack.add(plugins)

-- Load plugin configurations (order matters for dependencies)
require 'plugins.ui'
require 'plugins.snacks'
require 'plugins.editor'
require 'plugins.lsp'
require 'plugins.completion'
require 'plugins.treesitter'
require 'plugins.session'