vim.keymap.set("n", "<F3>", ":NvimTreeToggle<CR>")
return {
  "nvim-tree/nvim-tree.lua",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
      require("nvim-tree").setup({})
      require("nvim-web-devicons").setup({})
  end,
}
