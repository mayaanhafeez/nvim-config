-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

if vim.g.neovide then
  vim.g.neovide_cursor_animation_length = 0      -- cursor movement
  vim.g.neovide_cursor_trail_size = 0            -- cursor trail
  vim.g.neovide_cursor_animate_in_insert_mode = false
  vim.g.neovide_cursor_animate_command_line = false
  vim.g.neovide_cursor_vfx_mode = ""             -- particle effects
  vim.g.neovide_scroll_animation_length = 0      -- smooth scrolling
  vim.g.neovide_position_animation_length = 0    -- window/split movement
  vim.g.neovide_scale_factor = 1.0
  local function scale(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end
  vim.keymap.set("n", "<C-=>", function() scale(1.1) end)
  vim.keymap.set("n", "<C-->", function() scale(1/1.1) end)
  vim.keymap.set("n", "<C-0>", function() vim.g.neovide_scale_factor = 1.0 end)
end
