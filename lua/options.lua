-- Allow virtual text + display underneath if on current line
vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = { current_line = true },
  underline = true,
  update_in_insert = false
})

-- display virtual text as virtual line under current line
local og_virt_text
local og_virt_line
vim.api.nvim_create_autocmd({ 'CursorMoved', 'DiagnosticChanged' }, {
  group = vim.api.nvim_create_augroup('diagnostic_only_virtlines', {}),
  callback = function()
    if og_virt_line == nil then
      og_virt_line = vim.diagnostic.config().virtual_lines
    end

    -- ignore if virtual_lines.current_line is disabled
    if not (og_virt_line and og_virt_line.current_line) then
      if og_virt_text then
        vim.diagnostic.config({ virtual_text = og_virt_text })
        og_virt_text = nil
      end
      return
    end

    if og_virt_text == nil then
      og_virt_text = vim.diagnostic.config().virtual_text
    end

    local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1

    if vim.tbl_isempty(vim.diagnostic.get(0, { lnum = lnum })) then
      vim.diagnostic.config({ virtual_text = og_virt_text })
    else
      vim.diagnostic.config({ virtual_text = false })
    end
  end
})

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
