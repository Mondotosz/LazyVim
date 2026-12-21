return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ltex_plus = {
          enabled = false,
        },
      },
    },
    keys = {
      {
        "<leader>uW",
        function()
          local enabled = vim.lsp.is_enabled("ltex_plus")

          if not enabled then
            vim.lsp.config("ltex_plus", {
              settings = {
                ltex = {
                  language = "fr",
                  ["ltex-ls"] = {
                    logLevel = "warning",
                  },
                },
              },
            })
          end

          vim.lsp.enable("ltex_plus", not enabled)
          vim.notify("LTeX Plus " .. (enabled and "disabled" or "enabled"))
        end,
        desc = "Toggle French Grammar LSP",
      },
    },
  },
}
