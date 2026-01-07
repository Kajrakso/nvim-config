return {
  {
    'saadparwaiz1/cmp_luasnip'
  },
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    build = "make install_jsregexp",

    config = function()
      local ls = require("luasnip")
      local ls_loader = require("luasnip.loaders.from_lua")

      ls_loader.load({paths = "~/.config/nvim/snippets"})

      ls.config.set_config {
          history = true,
          updateevents = "TextChanged,TextChangedI",
          enable_autosnippets = true,
      }

      local group = vim.api.nvim_create_augroup('luasnip_latex', {clear = true})

      vim.keymap.set({'i', 's'}, "<a-j><a-k>",
      function()
          if ls.expand_or_jumpable() then ls.expand_or_jump() end
      end, { silent = true }
      )

      vim.keymap.set({"i", "s"}, "<a-k><a-j>",
      function()
          if ls.jumpable(-1) then ls.jump(-1) end
      end, { silent = true }
      )

      vim.api.nvim_create_autocmd({'Filetype'}, {
        group = group,
        pattern = {'tex'},
        callback = function()
          vim.keymap.set({'i', 's'}, "jk",
          function()
              if ls.expand_or_jumpable() then ls.expand_or_jump() end
          end, { silent = true }
          )

          vim.keymap.set({"i", "s"}, "kj",
          function()
              if ls.jumpable(-1) then ls.jump(-1) end
          end, { silent = true }
          )
        end
      })
    end
  }
}
