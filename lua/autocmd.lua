
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('vim-highlight-yank', { clear = true }),
  callback = function() vim.hl.hl_op({ higroup = "IncSearch", timeout = 150 }) end,
})


vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = vim.fn.expand("~/.config/hypr/hypridle.conf"),
  callback = function()
    vim.fn.system("pkill hypridle")
    vim.fn.system("hypridle >/dev/null 2>&1 &")
  end,
})


vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = vim.fn.expand("~/.config/hypr/hyprpaper.conf"),
  callback = function()
    vim.fn.system("pkill hyprpaper")
    vim.fn.system("hyprpaper >/dev/null 2>&1 &")
  end,
})

vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = vim.fn.expand("~/.config/waybar/config.jsonc"),
  callback = function()
    vim.fn.system("pkill waybar")
    vim.fn.system("waybar >/dev/null 2>&1 &")
  end,
})

vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = vim.fn.expand("~/.config/waybar/style.css"),
  callback = function()
    vim.fn.system("pkill waybar")
    vim.fn.system("waybar >/dev/null 2>&1 &")
  end,
})

