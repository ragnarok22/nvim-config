return {
  'mfussenegger/nvim-lint',
  ft = 'markdown',
  config = function()
    local lint = require 'lint'
    -- Python diagnostics are already provided by the Ruff language server.
    lint.linters_by_ft = { markdown = { 'markdownlint' } }

    vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
      group = vim.api.nvim_create_augroup('lint', { clear = true }),
      callback = function()
        if vim.bo.buftype == '' and vim.bo.modifiable then
          lint.try_lint()
        end
      end,
    })
  end,
}
