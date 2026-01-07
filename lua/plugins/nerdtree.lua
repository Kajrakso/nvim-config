return {
  {
  'preservim/nerdtree',
  config = function()
    vim.g.NERDTreeWinPos = "right"

    vim.keymap.set({'n'}, '<leader>ee', ':NERDTreeFocus<CR>')
    vim.keymap.set({'n'}, '<leader>et', ':NERDTreeToggle<CR>')
    vim.keymap.set({'n'}, '<leader>ef', ':NERDTreeFind<CR>')
    -- vim.keymap.set({'n'}, '<leader>ec', ':NERDTreeCWD<CR>')
  end
  }
}
