# dylan-nvim-config

Minimal Neovim 0.12+ configuration built on **vim.pack** (built-in plugin manager), **Snacks.nvim** (picker/explorer/terminal), **blink.cmp** (completion), **mini.nvim** (UI), and **tokyonight-night** (theme).

Designed for:
- Agent-driven coding (OpenCode) — fast read/edit via Snacks picker
- SSH sessions — no animations, images, or heavy UI
- Python + TypeScript/Astro + Lua + Rust + light Odoo (XML)
- Easy maintenance — ~15 plugins, one lockfile, no distro bloat

## Requirements

| Tool | Version | Install |
|------|---------|---------|
| Neovim | ≥ 0.12.7 | `brew install neovim` |
| Git | any | `brew install git` |
| ripgrep | any | `brew install ripgrep` |
| fd | any | `brew install fd` |
| fzf | any | `brew install fzf` |
| lazygit | any | `brew install lazygit` |
| delta | any | `brew install git-delta` |
| tree-sitter-cli | any | `brew install tree-sitter-cli` |
| Node.js | ≥ 20 | `brew install node` |
| Python | ≥ 3.11 | `brew install python` |
| Nerd Font | optional | FiraCode Nerd Font installed |

## Install

```bash
# Clone to config directory
git clone https://github.com/dylanngn/dylan-nvim-config ~/.config/nvim

# Start Neovim — vim.pack will install plugins from nvim-pack-lock.json
nvim
```

On first run, plugins are installed at pinned revisions from `nvim-pack-lock.json`. Run `:checkhealth` to verify.

## Plugin Manager: vim.pack

| Command | Action |
|---------|--------|
| `:packupdate` | Update plugins (interactive, `:write` to confirm) |
| `:packupdate ++offline` | Switch versions from lockfile only |
| `:packdel <name>` | Remove inactive plugin |
| `:lua vim.pack.get()` | List plugins with status |
| `:lua vim.pack.update()` | Programmatic update |

Lockfile: `nvim-pack-lock.json` (tracked in git)

## Key Maps (leader = Space)

### Snacks Picker (`<leader>f` = find, `<leader>s` = search)
| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Git files |
| `<leader>fr` | Recent files |
| `<leader>fc` | Config files |
| `<leader>fp` | Projects |
| `<leader>fb` | Buffers |
| `<leader>/` | Live grep |
| `<leader>sg` | Grep |
| `<leader>sw` | Grep word/selection |
| `<leader>sd` | Diagnostics |
| `<leader>sh` | Help tags |
| `<leader>sk` | Keymaps |
| `<leader>e` | File explorer |

### Git
| Key | Action |
|-----|--------|
| `<leader>gg` | Lazygit |
| `<leader>gb` | Branches |
| `<leader>gl` | Log |
| `<leader>gs` | Status |
| `<leader>gd` | Diff hunks |
| `]c` / `[c` | Next/prev hunk |
| `<leader>hs` | Stage hunk |
| `<leader>hr` | Reset hunk |
| `<leader>hp` | Preview hunk |

### LSP (built-in 0.11+)
| Key | Action |
|-----|--------|
| `gd` | Definition |
| `grn` | Rename |
| `gra` | Code action |
| `grr` | References |
| `gri` | Implementation |
| `grt` | Type definition |
| `gO` | Document symbols |
| `K` | Hover |
| `<C-S>` | Signature help |

### Format / Lint
| Key | Action |
|-----|--------|
| `<leader>f` | Format buffer (conform) |
| `<leader>cl` | Lint buffer (nvim-lint) |

### Toggles (`<leader>t`)
| Key | Toggle |
|-----|--------|
| `ts` | Spelling |
| `tw` | Wrap |
| `tL` | Relative numbers |
| `td` | Diagnostics |
| `tl` | Line numbers |
| `tc` | Conceal level |
| `tT` | Treesitter |
| `tb` | Dark background |
| `th` | Inlay hints |
| `tg` | Indent guides |
| `tD` | Dim |
| `tz` | Zen mode |

### Search/Replace
| Key | Action |
|-----|--------|
| `<leader>sr` | Project search/replace (grug-far) |
| `<leader>sR` | Current file search/replace |

### Terminal
| Key | Action |
|-----|--------|
| `<C-/>` | Toggle floating terminal |

## LSP Servers (auto-installed via Mason)

| Language | Server | Format | Lint |
|----------|--------|--------|------|
| Lua | lua_ls | stylua | — |
| Python | pyright + ruff | ruff | ruff |
| TypeScript/JS | ts_ls | prettierd | eslint* |
| Astro | astro | prettierd | eslint* |
| Rust | rust_analyzer | rustfmt | — |
| Bash | bashls | shfmt | shellcheck |
| Dockerfile | dockerls | dockerls | hadolint* |
| XML (Odoo) | lemminx | lemminx | — |
| HTML/CSS/XML | emmet | prettierd | — |

*eslint/hadolint only run if config file present in project.

## Mason Tools

Run `:Mason` to manage. Ensured on startup:
```
lua-language-server, pyright, ruff, typescript-language-server,
astro-language-server, rust-analyzer, bash-language-server,
docker-language-server, emmet-language-server, lemminx,
stylua, shfmt, prettierd, shellcheck
```

## Treesitter Parsers

Installed on first run: `bash c diff html lua luadoc markdown markdown_inline python query rust toml typescript tsx javascript json yaml vim vimdoc xml dockerfile`

## SSH Tips

Config auto-detects SSH via `$SSH_TTY` and disables:
- Animations (`snacks.animate`)
- Smooth scroll (`snacks.scroll`)
- Image protocol (`snacks.image`)
- Scope dimming (`snacks.dim`)

Terminal: Ghostty (works with `TERM=xterm-256color`)

## Maintenance

```bash
# Update plugins
nvim -c ':packupdate' -c ':qa'

# Update Mason tools
nvim -c ':MasonToolsUpdate' -c ':qa'

# Health check
nvim -c ':checkhealth' -c ':qa'

# Format config
stylua lua/
```

## Structure

```
~/.config/nvim/
├── init.lua                    # Entry point
├── nvim-pack-lock.json         # Plugin lockfile (tracked)
├── stylua.toml                 # Formatter config
├── .gitignore
├── lua/
│   ├── config/
│   │   ├── options.lua         # vim.o settings
│   │   ├── keymaps.lua         # Global keymaps
│   │   └── autocmds.lua        # Autocommands
│   └── plugins/
│       ├── ui.lua              # theme, mini, which-key, todo, fidget
│       ├── snacks.lua          # picker, explorer, terminal, etc.
│       ├── editor.lua          # gitsigns, grug-far, guess-indent
│       ├── lsp.lua             # LSP, Mason, conform, nvim-lint
│       ├── completion.lua      # blink.cmp + LuaSnip
│       └── treesitter.lua      # Treesitter setup
└── lsp/                        # (empty - configs inline in lsp.lua)
```

## License

MIT © Dylan Nguyen