return {
  {
   'nvim-telescope/telescope-fzf-native.nvim',
   build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release'
  },
  {
    'nvim-telescope/telescope.nvim', tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },

    config = function()
      local telescope = require('telescope')
      local builtin = require('telescope.builtin')

      telescope.setup{
          defaults = {
              prompt_prefix = "> ",
          },
          extensions = {
            fzf = {}
          }
      }

      telescope.load_extension('fzf')

      vim.keymap.set('n', '<leader>fa', builtin.find_files, {})
      vim.keymap.set('n', '<leader>ff', builtin.git_files, {})
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
      vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, {})
      vim.keymap.set('n', '<leader>fc', builtin.current_buffer_fuzzy_find, {})
      vim.keymap.set('n', '<leader>fk', builtin.keymaps, {})
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})

      vim.keymap.set('n', '<leader>en', function()
        builtin.find_files(
          {cwd = vim.fn.stdpath("config")}
        )
      end)

      vim.keymap.set('n', '<leader>ec', function()
        builtin.find_files(
          {cwd = '~/src/proj'}
        )
      end)

      vim.keymap.set('n', '<leader>eu', function()
        builtin.find_files(
          {cwd = '~/uni/'}
        )
      end)

    end
  }
}
