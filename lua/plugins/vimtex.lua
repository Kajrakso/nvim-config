return {
  {
    'lervag/vimtex',
    config = function ()
      vim.g.vimtex_view_method = 'zathura'
      vim.g.tex_conceal='abdmgs'

      local group = vim.api.nvim_create_augroup('vimtex', {clear = true})

      vim.api.nvim_create_autocmd({'Filetype'}, {
        group = group,
        pattern = {'tex'},
        callback = function()
          --vim.g.luasnip_exp_forw = 'jk'
          --vim.g.luasnip_exp_back = 'kj'
        end
      })

      vim.keymap.set("n", "<leader>vc", function()
        vim.opt_local.conceallevel = vim.opt_local.conceallevel:get() == 1 and 0 or 1
        end, { desc = "Toggle conceal level" })
      end
  }
}
