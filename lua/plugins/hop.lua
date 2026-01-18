vim.keymap.set({ "n", "v" }, "<leader><leader>w", ":HopWord<CR>", { desc = "Hop to any word in the buffer" })
vim.keymap.set({ "n", "v" }, "<leader><leader>ha", ":HopAnywhere<CR>", { desc = "Hop to anywhere in the buffer" })
vim.keymap.set({ "n", "v" }, "<leader><leader>hv", ":HopVertical<CR>", { desc = "Hop to anywhere in the current column" })
vim.keymap.set({ "n", "v" }, "<leader><leader>hl", ":HopLine<CR>", { desc = "Hop to the beginning of any line in the buffer" })
vim.keymap.set({ "n", "v" }, "<leader><leader>hp", ":HopPattern<CR>", { desc = "Hop to anywhere matching the pattern in the current buffer" })

return {
    'smoka7/hop.nvim',
    version = "*",
    opts = {
        keys = 'etovxqpdygfblzhckisuran'
    }
}
