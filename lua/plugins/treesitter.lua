-- treesitter
-- https://github.com/nvim-treesitter/nvim-treesitter
--
-- On the `main` branch: a full rewrite of the old `master` plugin (now
-- archived). It only installs parsers/queries; highlighting, folding and
-- indentation are enabled directly via Neovim's built-in `vim.treesitter`
-- API rather than plugin config options. Requires Neovim 0.12+.

local parsers = {
  'bash',
  'c',
  'cmake',
  'css',
  'diff',
  'dockerfile',
  'gitignore',
  'go',
  'html',
  'javascript',
  'json',
  'lua',
  'luadoc',
  'make',
  'markdown',
  'markdown_inline',
  'python',
  'query',
  'regex',
  'sql',
  'terraform',
  'toml',
  'typescript',
  'vim',
  'vimdoc',
  'yaml',
}

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').install(parsers)

    -- Enable treesitter highlighting + indentation for any filetype with an
    -- installed parser (mirrors old highlight.enable/indent.enable = true).
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        local ok = pcall(vim.treesitter.start, args.buf)
        if ok then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
