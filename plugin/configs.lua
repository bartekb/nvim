local g = vim.g
local opt = vim.opt

g.mapleader = " "
g.maplocalleader = "\\"

opt.autoindent = true
opt.clipboard:prepend "unnamedplus"
opt.colorcolumn = "80"
opt.completeopt = { "menuone", "popup", "noinsert" }

opt.cursorline = true
opt.expandtab = true
opt.fillchars = { eob = " " }
opt.hlsearch = false
opt.ignorecase = true
opt.inccommand = "nosplit"
opt.laststatus = 3
opt.list = true
opt.listchars = { tab = "»·", trail = "·", nbsp = "␣", extends = "…", precedes = "…", eol = "↲" }
opt.mouse = "a"
opt.number = true
opt.numberwidth = 2
opt.relativenumber = true
opt.scrolloff = 8
opt.shiftwidth = 2
opt.shiftround = true
opt.showmode = false
opt.shortmess:append { I = true, c = true }
opt.signcolumn = "yes:2"
opt.smartcase = true
opt.smartindent = true
opt.softtabstop = 2
opt.splitbelow = true
opt.splitright = true
opt.swapfile = false
opt.tabstop = 2
opt.termguicolors = true
opt.timeoutlen = 400
opt.undodir = os.getenv "HOME" .. "/.vim/undodir"
opt.undofile = true
opt.undolevels = 10000
opt.winborder = "rounded"
opt.wrap = false

-- opt.autocomplete = true
-- opt.complete = "o,.,w,b,u"
-- opt.completeopt = "fuzzy,menuone,noselect,popup,preview"

local has_osc52, osc52 = pcall(require, "vim.ui.clipboard.osc52")
if has_osc52 then
  g.clipboard = {
    name = "osc52 and fallback",
    copy = {
      ["+"] = osc52.copy "+",
      ["*"] = osc52.copy "*",
    },
    paste = {
      ["+"] = osc52.paste "+",
      ["*"] = osc52.paste "*",
    },
  }
end

vim.diagnostic.config({ virtual_text = false })

vim.cmd.filetype "plugin indent on"

vim.cmd "colorscheme catppuccin-mocha"
