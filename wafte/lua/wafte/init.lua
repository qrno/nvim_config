local M = {}

M.setup = function(opts)
  M.opts = opts

  local command = vim.api.nvim_create_user_command
  command('WafteTemplate', M.search, {})
end

M.search = function()
  local path = M.opts.path
  local telescope = require('telescope.builtin')
  local actions = require('telescope.actions')
  local action_state = require('telescope.actions.state')

  local select = function(prompt_bufnr)
    local selection = action_state.get_selected_entry()
    if selection ~= nil then
      actions.close(prompt_bufnr)
      vim.cmd.read(path .. '/' .. selection.value)
    else
      print("Nothing currently selected!")
    end
  end

  telescope.find_files {
    cwd = path,
    prompt_title = 'Template',
    attach_mappings = function(_, _)
      actions.select_default:replace(select)
      return true
    end,
  }
end

return M
