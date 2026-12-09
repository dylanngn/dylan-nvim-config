--[[ LSP / Format / Lint ]] -- nvim-lspconfig, mason, conform, nvim-lint, fidget

-- Mason setup
require('mason').setup {
  ui = { border = 'rounded' },
  registries = {
    'github:mason-org/mason-registry',
  },
}

require('mason-lspconfig').setup {
  automatic_enable = false, -- we enable manually via vim.lsp.enable()
}

-- Tools to ensure installed
local ensure_installed = {
  -- LSP servers
  'lua-language-server',
  'pyright',
  'ruff',
  'typescript-language-server',
  'astro-language-server',
  'rust-analyzer',
  'bash-language-server',
  'docker-language-server',
  'emmet-language-server',
  'lemminx',
  -- Formatters
  'stylua',
  'shfmt',
  'prettierd',
  -- Linters
  'shellcheck',
}

require('mason-tool-installer').setup {
  ensure_installed = ensure_installed,
  auto_update = false,
  run_on_start = true,
}

-- ===================================================================
-- LSP Server Configurations (vim.lsp.config + vim.lsp.enable)
-- ===================================================================

-- Global capabilities (can be overridden per-server)
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true
capabilities.textDocument.foldingRange = { dynamicRegistration = false, lineFoldingOnly = true }

-- Merge blink.cmp capabilities
local ok, blink = pcall(require, 'blink.cmp')
if ok then
  capabilities = vim.tbl_deep_extend('force', capabilities, blink.get_lsp_capabilities())
end

-- Reduce file watching overhead in large workspaces
if capabilities.workspace then
  capabilities.workspace.didChangeWatchedFiles = nil
end

-- Default config applied to all servers
vim.lsp.config('*', {
  capabilities = capabilities,
  root_markers = { '.git' },
})

-- lua_ls
vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.luarc.jsonc', '.luacheckrc', '.stylua.toml', 'stylua.toml', 'selene.toml', 'selene.yml', '.git' },
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        checkThirdParty = false,
        library = vim.api.nvim_get_runtime_file('', true),
      },
      format = { enable = false }, -- stylua handles formatting
      diagnostics = {
        globals = { 'vim', 'Snacks', 'MiniIcons', 'MiniStatusline', 'MiniTabline', 'MiniAi', 'MiniSurround', 'MiniPairs' },
      },
      hint = { enable = true, arrayIndex = 'Auto' },
    },
  },
})

-- pyright
vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', 'Pipfile', 'pyrightconfig.json', '.git' },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = 'workspace',
        typeCheckingMode = 'basic',
      },
    },
  },
})

-- ruff (lint + format)
vim.lsp.config('ruff', {
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' },
  init_options = {
    settings = {
      configuration = vim.fn.getcwd() .. '/pyproject.toml',
      configurationPreference = 'filesystemFirst',
      lineLength = 100,
    },
  },
})

-- typescript-language-server (ts_ls)
vim.lsp.config('ts_ls', {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact' },
  root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' },
  init_options = {
    hostInfo = 'neovim',
    preferences = {
      includeCompletionsForModuleExports = true,
      includeCompletionsWithInsertText = true,
      includeAutomaticOptionalChainCompletions = true,
    },
  },
})

-- astro
vim.lsp.config('astro', {
  cmd = { 'astro-ls', '--stdio' },
  filetypes = { 'astro' },
  root_markers = { 'package.json', 'astro.config.mjs', 'astro.config.ts', 'astro.config.js', '.git' },
})

-- rust-analyzer
vim.lsp.config('rust_analyzer', {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml', 'rust-project.json', '.git' },
  settings = {
    ['rust-analyzer'] = {
      cargo = { allFeatures = true },
      checkOnSave = { command = 'clippy' },
      procMacro = { enable = true },
      inlayHints = {
        bindingModeHints = { enable = true },
        chainingHints = { enable = true },
        closingBraceHints = { enable = true },
        closureReturnTypeHints = { enable = true },
        lifetimeElisionHints = { enable = 'always' },
        parameterHints = { enable = true },
        reborrowHints = { enable = 'always' },
        typeHints = { enable = true },
      },
    },
  },
})

-- bashls
vim.lsp.config('bashls', {
  cmd = { 'bash-language-server', 'start' },
  filetypes = { 'bash', 'sh' },
  root_markers = { '.git' },
})

-- dockerls
vim.lsp.config('dockerls', {
  cmd = { 'docker-langserver', '--stdio' },
  filetypes = { 'dockerfile' },
  root_markers = { 'Dockerfile', 'docker-compose.yml', 'docker-compose.yaml', '.git' },
})

-- emmet (for html, css, xml, astro, etc.)
vim.lsp.config('emmet_language_server', {
  cmd = { 'emmet-language-server', '--stdio' },
  filetypes = { 'html', 'css', 'scss', 'less', 'javascriptreact', 'typescriptreact', 'astro', 'vue', 'xml', 'php' },
  root_markers = { '.git' },
  init_options = {
    includeLanguages = {
      astro = 'html',
      xml = 'html',
    },
    showAbbreviationSuggestions = true,
    showExpandedAbbreviation = 'always',
  },
})

-- lemminx (XML for Odoo)
vim.lsp.config('lemminx', {
  cmd = { 'lemminx' },
  filetypes = { 'xml', 'xsd', 'xsl', 'xslt', 'svg' },
  root_markers = { '.git', '__manifest__.py', '__openerp__.py' },
  settings = {
    xml = {
      server = {
        workDir = vim.fn.stdpath 'cache' .. '/lemminx',
      },
      validation = { enabled = true },
      formatting = { enabled = true },
    },
  },
})

-- ===================================================================
-- Enable all servers
-- ===================================================================
local servers = {
  'lua_ls', 'pyright', 'ruff', 'ts_ls', 'astro', 'rust_analyzer',
  'bashls', 'dockerls', 'emmet_language_server', 'lemminx',
}

for _, server in ipairs(servers) do
  vim.lsp.enable(server)
end

-- ===================================================================
-- LSP Attach autocmd (keymaps, inlay hints, formatting)
-- ===================================================================
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
  callback = function(event)
    local buf = event.buf
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if not client then return end

    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = 'LSP: ' .. desc, silent = true })
    end

    -- Built-in keymaps (0.11+): gd, grn, gra, gri, grr, grt, gO, K, <C-S>
    -- We add/override:
    map('n', 'grn', vim.lsp.buf.rename, 'Rename')
    map({ 'n', 'x' }, 'gra', vim.lsp.buf.code_action, 'Code Action')
    map('n', 'grD', vim.lsp.buf.declaration, 'Declaration')

    -- Inlay hints toggle
    if client:supports_method 'textDocument/inlayHint' then
      map('n', '<leader>th', function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = buf })
      end, 'Toggle Inlay Hints')
    end

    -- Document highlight
    if client:supports_method 'textDocument/documentHighlight' then
      local hl_group = vim.api.nvim_create_augroup('lsp-highlight-' .. buf, { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = buf,
        group = hl_group,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = buf,
        group = hl_group,
        callback = vim.lsp.buf.clear_references,
      })
      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('lsp-detach-' .. buf, { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'lsp-highlight-' .. event2.buf, buffer = event2.buf }
        end,
      })
    end
  end,
})

-- ===================================================================
-- Format: conform.nvim
-- ===================================================================
require('conform').setup {
  notify_on_error = false,
  format_on_save = function(bufnr)
    local disable_filetypes = { c = true, cpp = true }
    local lsp_format_opt = disable_filetypes[vim.bo[bufnr].filetype] and 'never' or 'fallback'
    return { timeout_ms = 1000, lsp_format = lsp_format_opt }
  end,
  formatters_by_ft = {
    lua = { 'stylua' },
    python = { 'ruff_format', 'ruff_organize_imports' },
    javascript = { 'prettierd', 'prettier', stop_after_first = true },
    javascriptreact = { 'prettierd', 'prettier', stop_after_first = true },
    typescript = { 'prettierd', 'prettier', stop_after_first = true },
    typescriptreact = { 'prettierd', 'prettier', stop_after_first = true },
    astro = { 'prettierd', 'prettier', stop_after_first = true },
    json = { 'prettierd', 'prettier', stop_after_first = true },
    jsonc = { 'prettierd', 'prettier', stop_after_first = true },
    yaml = { 'prettierd', 'prettier', stop_after_first = true },
    markdown = { 'prettierd', 'prettier', stop_after_first = true },
    html = { 'prettierd', 'prettier', stop_after_first = true },
    css = { 'prettierd', 'prettier', stop_after_first = true },
    scss = { 'prettierd', 'prettier', stop_after_first = true },
    sh = { 'shfmt' },
    bash = { 'shfmt' },
    rust = { 'rustfmt' },
    xml = { 'lemminx' },
    dockerfile = { 'dockerls' },
  },
  formatters = {
    shfmt = { prepend_args = { '-i', '2', '-ci', '-sr' } },
    rustfmt = { prepend_args = { '--edition', '2021' } },
  },
}

-- ===================================================================
-- Lint: nvim-lint
-- ===================================================================
require('lint').linters_by_ft = {
  python = { 'ruff' },
  sh = { 'shellcheck' },
  bash = { 'shellcheck' },
  dockerfile = { 'hadolint' }, -- optional, install via mason if needed
}

vim.api.nvim_create_autocmd({ 'BufWritePost', 'BufReadPost', 'InsertLeave' }, {
  group = vim.api.nvim_create_augroup('lint', { clear = true }),
  callback = function()
    if vim.bo.modifiable and not vim.bo.readonly then
      require('lint').try_lint()
    end
  end,
})

-- Manual lint keymap
vim.keymap.set('n', '<leader>cl', function() require('lint').try_lint() end, { desc = 'Lint buffer' })