vim.o.number = true
vim.o.mouse = 'a'
vim.o.showmode = false
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.tabstop = 2

vim.cmd.filetype "plugin indent on"

vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- local has_osc52, osc52 = pcall(require, "vim.ui.clipboard.osc52")
-- if has_osc52 then
--   g.clipboard = {
--     name = "osc52 and fallback",
--     copy = {
--       ["+"] = osc52.copy "+",
--       ["*"] = osc52.copy "*",
--     },
--     paste = {
--       ["+"] = osc52.paste "+",
--       ["*"] = osc52.paste "*",
--     },
--   }
-- end

-- vim: ts=2 sts=2 sw=2 et
