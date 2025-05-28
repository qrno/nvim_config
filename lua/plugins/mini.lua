return {
  {
    'echasnovski/mini.nvim',
    version = false,
    config = function()
      require('mini.basics').setup {}
      require('mini.trailspace').setup {}
      require('mini.starter').setup {}
      require('mini.statusline').setup {}
      require('mini.pairs').setup {}

      require('mini.files').setup {}
      vim.keymap.set('n', '<leader>fm', ':lua MiniFiles.open()<CR>')

      require('mini.pick').setup {}
      vim.keymap.set('n', '<leader>fs', ':Pick files<CR>')

      -- require('mini.completion').setup{}

      require('mini.icons').setup{}

      require('mini.git').setup{}

      local hipatterns = require('mini.hipatterns')
      hipatterns.setup {
        highlighters = {
          fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
          hack  = { pattern = '%f[%w]()HACK()%f[%W]',  group = 'MiniHipatternsHack'  },
          todo  = { pattern = '%f[%w]()TODO()%f[%W]',  group = 'MiniHipatternsTodo'  },
          note  = { pattern = '%f[%w]()NOTE()%f[%W]',  group = 'MiniHipatternsNote'  },
          solution  = { pattern = '%f[%w]()Solution Notes()%f[%W]',  group = 'MiniHipatternsNote'  },

          hex_color = hipatterns.gen_highlighter.hex_color(),
        }
      }
    end
  },
}
