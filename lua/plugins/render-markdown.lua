return {
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown', 'codecompanion' },
  opts = {
    render_modes = true,
    sign = {
      enabled = false,
    },
  },
  config = function()
    require('render-markdown').setup {}
  end,
}
