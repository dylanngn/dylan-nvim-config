--[[ Treesitter ]] -- nvim-treesitter main branch

local parsers = {
  'bash', 'c', 'diff', 'html', 'lua', 'luadoc',
  'markdown', 'markdown_inline', 'python', 'query',
  'rust', 'toml', 'typescript', 'tsx', 'javascript',
  'json', 'yaml', 'vim', 'vimdoc', 'xml', 'dockerfile',
}

-- Install missing parsers only once
local installed = require('nvim-treesitter').get_installed 'parsers'
local to_install = {}
for _, p in ipairs(parsers) do
  if not vim.tbl_contains(installed, p) then
    table.insert(to_install, p)
  end
end

if #to_install > 0 then
  require('nvim-treesitter').install(to_install)
end

-- FileType attach + features
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-attach', { clear = true }),
  callback = function(args)
    local buf = args.buf
    local ft = args.match
    local lang = vim.treesitter.language.get_lang(ft)
    if not lang then return end

    local ok = pcall(vim.treesitter.start, buf, lang)
    if not ok then return end

    -- Folds
    vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo.foldmethod = 'expr'

    -- Indent (if query exists)
    local has_indent = vim.treesitter.query.get(lang, 'indents') ~= nil
    if has_indent then
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

-- Additional highlight groups for Odoo XML
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-odoo', { clear = true }),
  pattern = { 'xml' },
  callback = function()
    -- Treesitter XML handles Odoo views well
  end,
})