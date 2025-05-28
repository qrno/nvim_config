return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
    config = function()
      vim.cmd.colorscheme('tokyonight-night')
      vim.cmd('highlight Comment guifg=#fae164')
    end
  }
}
