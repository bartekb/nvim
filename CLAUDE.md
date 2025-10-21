# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a Neovim configuration written in Lua. It uses the lazy.nvim plugin manager for plugin management and lazy-loading.

Always use context7 when I need code generation, setup or configuration steps, or
library/API documentation. This means you should automatically use the Context7 MCP
tools to resolve library id and get library docs without me having to explicitly ask.

## Architecture

### Bootstrap & Load Order

The configuration follows a specific load order defined in `init.lua`:

1. **Options** (`lua/options.lua`) - Global vim options and UI settings
2. **Autocommands** (`lua/autocommands.lua`) - Event-driven automation
3. **Commands** (`lua/commands.lua`) - Custom user commands
4. **Lazy.nvim Bootstrap** (`lua/lazy_vim.lua`) - Clones and initializes lazy.nvim if not present
5. **Plugin Specs** (`lua/plugins/init.lua`) - Plugin declarations and lazy-loading configuration
6. **Lazy Setup** - Loads all plugins with config from `lua/lazy_config.lua`
7. **Mappings** (`lua/mappings.lua`) - All keybindings (loaded last to ensure plugins are available)
8. **Colorscheme** - Applies catppuccin theme

### Plugin Configuration Pattern

Plugins are declared in `lua/plugins/init.lua` as a table of specs. Each plugin spec can:
- Use `opts` for simple table-based configuration (passed to plugin's setup function)
- Use `config = function() require "plugins.configs.name" end` for complex configurations
- Use `lazy = true/false` or events (`event`, `cmd`, `keys`) for lazy-loading

Plugin-specific configurations live in `lua/plugins/configs/`:
- `blink.lua` - Completion engine (loads on InsertEnter)
- `conform.lua` - Formatting with format-on-save enabled
- `fzf.lua` - Fuzzy finder configuration
- `lsp.lua` - LSP server configurations
- `lualine.lua` - Status line
- `tree.lua` - Neo-tree file explorer
- `treesitter.lua` - Syntax highlighting and parsing

### Key Plugin Stack

- **Plugin Manager**: lazy.nvim
- **Completion**: blink.cmp (with nvim-autopairs)
- **LSP**: nvim-lspconfig (Lua, TypeScript, others commented out)
- **Formatting**: conform.nvim (prettierd/prettier for web, stylua for Lua, rustfmt, goimports/gofumpt for Go)
- **Linting**: nvim-lint (configured for Ruby, Fish, Go via golangcilint)
- **Fuzzy Finding**: fzf-lua
- **File Explorer**: neo-tree
- **Git Integration**: gitsigns, diffview.nvim
- **Syntax**: nvim-treesitter
- **Diagnostics**: trouble.nvim
- **Theme**: catppuccin

### LSP Configuration

LSP servers are configured in `lua/plugins/configs/lsp.lua`:
- **lua_ls**: Configured with vim globals and runtime library
- **ts_ls**: TypeScript/JavaScript (minimal config)
- **Commented out**: ruby_lsp, gopls, pyright, rust_analyzer

To enable additional LSP servers:
1. Uncomment or add server setup in `lua/plugins/configs/lsp.lua`
2. Ensure the LSP server is installed on the system
3. Restart Neovim

### Formatting & Linting

**Formatting** (conform.nvim in `lua/plugins/configs/conform.lua`):
- Format-on-save is **enabled** with 2s timeout
- Configured formatters: prettierd/prettier (web), stylua (Lua), rustfmt (Rust), goimports/gofumpt (Go)

**Linting** (nvim-lint in `lua/plugins/init.lua`):
- Runs on BufWritePost via autocommand
- Configured: ruby, fish, golangcilint for Go
- Web linters (biomejs, eslint_d, pylint) are commented out

### Keybindings

Leader key is `<Space>`. All keybindings are defined in `lua/mappings.lua`:

**Core mappings**:
- `<C-s>` - Save file
- `jk` (insert mode) - Escape to normal mode
- `<leader>y` - Yank entire file

**FZF** (`<leader>f*`):
- `<leader><leader>` - Find files
- `<leader>fb` - Buffers
- `<leader>fg` - Live grep
- `<leader>fw` - Word under cursor
- `<leader>fk` - Keymaps

**Git** (`<leader>g*`):
- `<leader>gs` - Git status
- `<leader>gd/gq/gf/gr` - Diffview operations
- `<leader>gh` - File history
- `<leader>gl/gL` - Line blame
- `]c/[c` - Next/prev hunk
- `<leader>h*` - Hunk operations (stage, reset, etc.)

**LSP** (`<leader>l*`):
- `<leader>lr` - Rename
- `<leader>la` - Code action
- `<leader>ld` - Go to definition
- `<leader>lf` - Format buffer

**Diagnostics** (`<leader>d*`):
- `<leader>dt` - Toggle diagnostics
- `<leader>dv` - Toggle virtual text
- `<leader>df` - Float diagnostic
- `<leader>xx` - Trouble diagnostics window

### Autocommands

Key autocommands in `lua/autocommands.lua`:
- Highlight on yank (200ms)
- Auto-close empty quickfix windows
- Run linter on BufWritePost
- Auto-open quickfix/location list on errors
- Set quickfix window height to 10

### Custom Commands

Defined in `lua/commands.lua`:
- `DiagnosticsToggle` - Toggle all diagnostics
- `DiagnosticsToggleVirtualText` - Toggle inline diagnostic text

## Modifying Configuration

### Adding a New Plugin

1. Add plugin spec to `lua/plugins/init.lua`:
   ```lua
   {
     "author/plugin-name",
     config = function()
       require "plugins.configs.plugin-name"
     end,
   }
   ```
2. Create `lua/plugins/configs/plugin-name.lua` if complex config needed
3. Restart Neovim or run `:Lazy reload`

### Adding Keybindings

Add to `lua/mappings.lua` using:
```lua
map("mode", "key", action, { desc = "Description" })
```

### Modifying LSP/Formatters

- **LSP servers**: Edit `lua/plugins/configs/lsp.lua`
- **Formatters**: Edit `lua/plugins/configs/conform.lua`
- **Linters**: Edit the nvim-lint config in `lua/plugins/init.lua` (lines 148-165)

## File Structure

```
.
├── init.lua                          # Entry point
├── lua/
│   ├── options.lua                   # Vim options
│   ├── autocommands.lua              # Autocommands
│   ├── commands.lua                  # Custom commands
│   ├── mappings.lua                  # All keybindings
│   ├── lazy_vim.lua                  # Lazy.nvim bootstrap
│   ├── lazy_config.lua               # Lazy.nvim settings
│   └── plugins/
│       ├── init.lua                  # Plugin specifications
│       └── configs/                  # Plugin-specific configs
│           ├── blink.lua
│           ├── conform.lua
│           ├── fzf.lua
│           ├── lsp.lua
│           ├── lualine.lua
│           ├── tree.lua
│           └── treesitter.lua
```

## Important Settings

- **Leader key**: `<Space>`
- **Tab width**: 2 spaces (expandtab enabled)
- **Line numbers**: Enabled with cursorline
- **Signcolumn**: Always shown
- **Format on save**: Enabled (2s timeout)
- **Lint on save**: Enabled
- **Mouse**: Enabled
- **Persistent undo**: Enabled
- **Fold method**: Indent (foldlevel: 10)
