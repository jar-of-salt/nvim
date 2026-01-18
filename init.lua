-- disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- set leader
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.keymap.set('', '<Space>', '<Nop>', { silent=true })

-- Configurations
require('options')
require('config.lazy')
require('mappings')
require('pure-text')
require('dev')

-- TODO: fix indentation in visual mode kicking you out 
-- after a single indentation
