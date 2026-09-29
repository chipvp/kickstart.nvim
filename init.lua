vim.loader.enable() -- cache compiled Lua modules for faster startup

require 'config.options' -- options
require 'config.keymaps' -- keymaps
require 'config.autocmds' -- custom code snippets
require 'config.lazy' -- Lazy setup
