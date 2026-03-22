local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
  { "nvim-tree/nvim-tree.lua" },
  { "nvim-lualine/lualine.nvim" },

  { "folke/tokyonight.nvim" },
  { "rose-pine/neovim", name = "rose-pine" },

  {
    "mcchrish/zenbones.nvim",
    dependencies = { "rktjmp/lush.nvim" }
  },
})

vim.cmd("colorscheme zenbones")

vim.api.nvim_set_hl(0, "Normal", { fg = "#c8c8c8", bg = "#121212" })
vim.api.nvim_set_hl(0, "Comment", { fg = "#7a7a7a", italic = true })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#3a3a3a" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1a1a1a" })

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
require("nvim-tree").setup()

vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>")
