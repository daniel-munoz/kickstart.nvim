return {
  'zbirenbaum/copilot.lua',
  enabled = false, -- vim.fn.getenv 'PROJECT_CONTEXT' == 'personal',
  cmd = 'Copilot',
  event = 'InsertEnter',
  config = function()
    require('copilot').setup {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept = '<M-CR>',
          accept_word = '<M-j>',
          accept_line = '<M-l>',
          next = '<M-]>',
          prev = '<M-[>',
          dismiss = '<C-]>',
        },
      },
      panel = {
        keymap = {
          open = false, -- avoids conflict with suggestion.keymap.accept = '<M-CR>'
        },
      },
      filetypes = {
        yaml = false,
        markdown = false,
        help = false,
        gitcommit = false,
        gitrebase = false,
        hgcommit = false,
        svn = false,
        cvs = false,
        ['.'] = false,
      },
      copilot_node_command = 'node', -- Node.js version must be > 20.x
      server_opts_overrides = {},
    }
  end,
}
