vim.keymap.set("n", "<leader><leader>ff", ":Telescope find_files<CR>")

return {
    'nvim-telescope/telescope.nvim',
    version = 'v0.1.9',
    dependencies = {
        'nvim-lua/plenary.nvim',
    },
    opts = {
        extensions = {
            file_browser = {
                hijack_netrw = true
            }
        }
    }
}
