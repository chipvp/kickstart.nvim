return {
  'olimorris/codecompanion.nvim',
  opts = {},
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
  },
  config = function()
    require('codecompanion').setup {
      strategies = {
        chat = {
          variables = {}, -- ensure this is a table so mcphub can register MCP variables
        },
      },
      extensions = {
        mcphub = {
          callback = 'mcphub.extensions.codecompanion',
          opts = {
            show_result_in_chat = true,
            make_vars = true,
            make_slash_commands = true,
          },
        },
      },
    }
    vim.keymap.set('n', '<leader>cca', ':CodeCompanionActions<CR>')
    vim.keymap.set('n', '<leader>cct', ':CodeCompanionChat Toggle<CR>')
    vim.keymap.set('n', '<leader>ccg', ':CodeCompanion /commit<CR>')

    vim.keymap.set('n', '<leader>ccf', ':CodeCompanion /fix<CR>')
    vim.keymap.set('v', '<leader>ccf', ":'<,'>CodeCompanion' /fix<CR>")

    vim.keymap.set('n', '<leader>cce', ':CodeCompanion /explain<CR>')
    vim.keymap.set('v', '<leader>cce', ":'<,'>CodeCompanion' /explain<CR>")

    vim.keymap.set('n', '<leader>ccd', ':CodeCompanion /lsp<CR>')
    vim.keymap.set('v', '<leader>ccd', ":'<,'>CodeCompanion /lsp<CR>")
  end,
}
