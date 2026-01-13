-- Common escapes
vim.keymap.set('i', 'jk', '<ESC>')
vim.keymap.set('i', 'JK', '<ESC>')
vim.keymap.set('v', 'jk', '<ESC>')
vim.keymap.set('v', 'JK', '<ESC>')

-- Re-source
vim.keymap.set('n', '<leader>~', ':source ~/.config/nvim/init.lua')

-- Keep cursor vertically centered when navigating a search
vim.keymap.set('n', 'n', 'nzz')
vim.keymap.set('n', 'N', 'nzz')

-- Yank remainder of line with Y
vim.keymap.set('n', 'Y', 'y$')

-- Split Navigation
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- TODO: nerdtree or alternative

-- TODO: easymotion


