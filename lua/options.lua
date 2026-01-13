-- Spacing
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true -- Use spaces instead of tabs
vim.o.smartindent = true -- Enable smart automatic indentation

-- Line numbers
vim.o.number = true
vim.o.relativenumber = true

-- Cursor Highlighting
-- vim.o.cursorline = true
-- vim.o.cursorcolumn = true

-- Scroll
vim.o.scrolloff = 10

-- Wrapping
vim.o.wrap = false

-- Search ;; incsearch is enabled by default
vim.o.ignorecase = true
vim.o.smartcase = true

-- Show pending commands in the bottom right of the buffer
vim.o.showcmd = true

-- Show current mode on last line
vim.o.showmode = true

-- Allow persistent, cross-session undo history
vim.o.undofile = true
