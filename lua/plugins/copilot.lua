return {
  {
    'github/copilot.vim',
    enabled = true,
    config = function()
        vim.api.nvim_create_autocmd('LspAttach', {
            group = vim.api.nvim_create_augroup('LspConfigCopilot', {}),
            callback = function(ev)
                vim.api.nvim_command('Copilot disable')

                vim.api.nvim_set_hl(0, 'CopilotSuggestion', {
                  fg = '#555555',
                  ctermfg = 8,
                  force = true
                })
            end
        })
    end
  }
}


