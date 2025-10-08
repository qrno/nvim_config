--[[
Vim options.
More information with ":h option-summary"
--]]

vim.opt.number = true
vim.opt.mouse = 'a'
vim.opt.showmode = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.cursorline = true
vim.opt.undofile = true
vim.opt.list = true

--[[
Plugins
--]]

vim.pack.add({
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/neovim/nvim-lspconfig',
})

--[[
LSP Config
With vim.lsp and nvim-lspconfig
--]]

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      diagnostics = {
        globals = { 'vim' }
      }
    }
  }
})
vim.lsp.enable('lua_ls')
vim.lsp.enable('clangd')
vim.lsp.enable('pyright')
vim.lsp.enable('ruff')

--[[
mini.nvim
--]]
require('mini.basics').setup {}
require('mini.statusline').setup {}
require('mini.completion').setup {}
require('mini.snippets').setup {}
require('mini.pairs').setup {}

require('mini.ai').setup {}
require('mini.surround').setup {}
require('mini.files').setup {}
require('mini.pick').setup {}
require('mini.starter').setup {}

require('mini.trailspace').setup {}
require('mini.clue').setup {}

require('mini.jump').setup {}
require('mini.jump2d').setup {
  view = { n_steps_ahead = 1 },
}

--[[
Remove "padding" around neovim
Source: https://github.com/neovim/neovim/issues/16572#issuecomment-1954420136
--]]
vim.api.nvim_create_autocmd({ "UIEnter", "ColorScheme" }, {
  callback = function()
    local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
    if not normal.bg then return end
    io.write(string.format("\027]11;#%06x\027\\", normal.bg))
  end,
})

vim.api.nvim_create_autocmd("UILeave", {
  callback = function() io.write("\027]111\027\\") end,
})

--[[
Diagnostic Configs
Source: https://github.com/echasnovski/MiniMax/blob/main/src/nvim-0.11/plugin/10_options.lua
--]]

local diagnostic_opts = {
  signs = { priority = 9999, severity = { min = 'WARN', max = 'ERROR' } },
  underline = { severity = { min = 'HINT', max = 'ERROR' } },

  virtual_lines = false,
  virtual_text = {
    current_line = true,
    severity = { min = 'ERROR', max = 'ERROR' },
  },

  update_in_insert = false,
}
