return {
  '3rd/image.nvim',
  build = false,
  config = function()
    require('image').setup {
      backend = 'kitty',
      kitty_method = 'normal',
      processor = 'magick_cli',
      -- In tmux the kitty graphics protocol has no zindex support, so images
      -- "float" over whatever is drawn later. Hide them when this tmux window
      -- loses focus (switching tmux windows with C-a n/p etc.) and redraw on return.
      tmux_show_only_in_active_window = true,
      integrations = {
        markdown = {
          enabled = true,
          download_remote_images = true,
        },
      },
    }
  end,
}
