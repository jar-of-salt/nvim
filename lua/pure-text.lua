-- Define an augroup for filetype-specific wrap settings
local wrap_group = vim.api.nvim_create_augroup("FileTypeWrapSettings", { clear = true })

-- Autocommand to enable wrap, linebreak, and smart movement for specific file types
vim.api.nvim_create_autocmd("FileType", {
  group = wrap_group,
  -- Use a list for multiple file types
  pattern = { "md", "markdown", "txt", "help" },
  callback = function()
    vim.wo.wrap = true       -- Enable visual line wrapping (soft wrap)
    vim.wo.linebreak = true  -- Wrap at word boundaries rather than characters
    -- Remap j/k to gj/gk for moving by visual lines when wrapped
    vim.wo.list = false      -- Disable list chars (like whitespace display) for a cleaner wrap
    vim.api.nvim_buf_set_keymap(0, 'n', 'j', 'gj', { noremap = true, silent = true })
    vim.api.nvim_buf_set_keymap(0, 'n', 'k', 'gk', { noremap = true, silent = true })
    vim.api.nvim_buf_set_keymap(0, 'v', 'j', 'gj', { noremap = true, silent = true })
    vim.api.nvim_buf_set_keymap(0, 'v', 'k', 'gk', { noremap = true, silent = true })
  end,
})
