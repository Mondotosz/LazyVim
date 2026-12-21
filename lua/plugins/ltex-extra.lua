return {
  {
    "barreiroleo/ltex_extra.nvim",
    lazy = false,
    config = function()
      require("ltex_extra").setup({
        load_langs = { "fr" },
        init_check = false,
        path = vim.fn.stdpath("data") .. "/ltex",
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("LtexExtraAttach", { clear = true }),
        callback = function(event)
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client.name == "ltex_plus" then
            vim.api.nvim_buf_call(event.buf, function()
              require("ltex_extra").reload({ "fr" })
            end)
          end
        end,
      })
    end,
  },
}
