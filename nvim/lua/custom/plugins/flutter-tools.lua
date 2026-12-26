-- lua/custom/plugins/dart.lua
return {
  {
    "akinsho/flutter-tools.nvim",
    ft = "dart",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      lsp = {
        on_attach = function(client, bufnr)
          vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {
            buffer = bufnr,
            desc = 'LSP: Code Action',
          })
        end,
      },
    },
  },
}