return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    local function lsp_servers()
      local buf_clients = vim.lsp.get_clients()
      if #buf_clients == 0 then
        return 'No LSP'
      end
      local names = {}
      for _, client in pairs(buf_clients) do
        table.insert(names, client.name)
      end
      return 'LSP: ' .. table.concat(names, '|')
    end

    require('lualine').setup {
      options = {
        icons_enabled = true,
        theme = 'auto',
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = {
          { 'filename', path = 1 },
        },
        lualine_x = { lsp_servers },
        lualine_y = { 'location' },
        lualine_z = { 'progress' },
      },
    }
  end
}
