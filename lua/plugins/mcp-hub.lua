return {
  'ravitemer/mcphub.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
  },
  build = 'bundled_build.lua', -- Bundles `mcp-hub` binary along with the neovim plugin
  config = function()
    require('mcphub').setup {
      use_bundled_binary = true, -- Use local `mcp-hub` binary

      --- `mcp-hub` binary related options ---
      config = vim.fn.expand '~/.config/mcphub/servers.json', -- Absolute path to MCP Servers config file (will create if not exists)
      port = 37373, -- The port `mcp-hub` server listens on
      shutdown_delay = 60 * 10 * 000, -- Delay in ms before shutting down the server when last instance closes (default: 10 minutes)
      mcp_request_timeout = 60000, -- Max time allowed for a MCP tool or resource to execute in ms, set longer for long running tasks

      --- Chat-plugin related options ---
      auto_approve = false, -- Auto approve mcp tool calls
      auto_toggle_mcp_servers = true, -- Let LLMs start and stop MCP servers automatically

      --- Plugin specific options ---
      native_servers = {},
      ui = {
        window = {
          width = 0.8, -- 0-1 (ratio); "50%" (percentage); 50 (raw number)
          height = 0.8, -- 0-1 (ratio); "50%" (percentage); 50 (raw number)
          align = 'center', -- "center", "top-left", "top-right", "bottom-left", "bottom-right", "top", "bottom", "left", "right"
          relative = 'editor',
          zindex = 50,
          border = 'rounded', -- "none", "single", "double", "rounded", "solid", "shadow"
        },
        wo = { -- window-scoped options (vim.wo)
          winhl = 'Normal:MCPHubNormal,FloatBorder:MCPHubBorder',
        },
      },
      on_ready = function(hub)
        -- Called when hub is ready
      end,
      on_error = function(err)
        -- Called on errors
      end,
    }
  end,
}
