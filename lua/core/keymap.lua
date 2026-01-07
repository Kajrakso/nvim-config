local map = vim.keymap.set

map({'n'}, '<leader>ss', ':set spell!<CR>')
map({'n'}, '<leader>se', ':set spelllang=en<CR>')
map({'n'}, '<leader>sn', ':set spelllang=nn<CR>')

-- source files
map({'n'}, '<leader><leader>c', ':so ~/.config/nvim/init.lua<CR>')
map({'v'}, '<leader>x', ':lua<CR>')
map({'n'}, "<leader><leader>s", ":so ~/.config/nvim/plugin/luasnip.lua<CR>")

map('n', '<A-h>', function()
  if #vim.api.nvim_list_wins() == 1 then
    vim.cmd('wincmd v')
  end
  vim.cmd('wincmd h')
end)

map('n', '<A-j>', function()
  if #vim.api.nvim_list_wins() == 1 then
    vim.cmd('wincmd s')
  end
  vim.cmd('wincmd j')
end)

map('n', '<A-k>', function()
  if #vim.api.nvim_list_wins() == 1 then
    vim.cmd('wincmd s')
  end
  vim.cmd('wincmd k')
end)

map('n', '<A-l>', function()
  if #vim.api.nvim_list_wins() == 1 then
    vim.cmd('wincmd v')
  end
  vim.cmd('wincmd l')
end)

-- moving lines with Alt-hjkl
map({'v'}, '<A-j>', ':m \'>+1<CR>gv=gv')
map({'v'}, '<A-k>', ':m \'<-2<CR>gv=gv')

-- resize panes
map({'n'}, '<C-Left>',   ':vertical      resize +3<CR>')
map({'n'}, '<C-Right>',  ':vertical      resize -3<CR>')
map({'n'}, '<C-Up>',     ':horizontal    resize +3<CR>')
map({'n'}, '<C-Down>',   ':horizontal    resize -3<CR>')

-- jk goes up/down even on broken lines
map({'n'}, 'k', 'gk')
map({'n'}, 'j', 'gj')

-- scrolling and center cursor
map({'n'}, '<C-d>' ,'10jzz')
map({'n'}, '<C-u>' ,'10kzz')

-- save current file
map({'n'}, '<C-s>', ':w<CR>')

-- easier [ and ]
map({'i'}, '<M-8>', '[')
map({'i'}, '<M-9>', ']')

-- yank to system clipboard :30vs .<CR>
map({'v'}, '<leader>y', '"+y')
map({'n'}, '<leader>p', '"+p')
map({'v'}, '<leader>p', '"+p')

-- tabs
-- map({'n'}, '<leader>te', ':tabedit<CR>')
-- map({'n'}, '<leader>tc', ':tabclose<CR>')
-- map({'n'}, '<tab>', ':tabnext<CR>')
-- map({'n'}, '<s-tab>', ':tabprev<CR>')

-- change current working dir
map({'n'}, '<leader>cw', ':cd %:h<cr>')
