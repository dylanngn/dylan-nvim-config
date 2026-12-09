--[[
=====================================================================
                    dylan-nvim-config
=====================================================================
Kickstart-modular on vim.pack (Neovim 0.12+)
~15 plugins, Snacks picker/explorer, blink.cmp, mini.nvim, tokyonight
MIT License - https://github.com/dylanngn/dylan-nvim-config
=====================================================================
]]

-- Leader must be set before plugins load
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Faster startup: cache compiled Lua modules
vim.loader.enable()

-- No Nerd Font required (but FiraCode Nerd Font installed on this machine)
vim.g.have_nerd_font = false

-- Load core config modules
require 'config.options'
require 'config.keymaps'
require 'config.autocmds'

-- Bootstrap vim.pack plugins
require 'plugins'