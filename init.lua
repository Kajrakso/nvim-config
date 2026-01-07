vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.diagnostic._original_jump = vim.diagnostic.jump

require('core.lazy')
require('core.keymap')
require('core.option')
require('core.lsp')
