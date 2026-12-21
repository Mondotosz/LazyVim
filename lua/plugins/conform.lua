local oxfmt_filetypes = {
  "javascript",
  "javascriptreact",
  "typescript",
  "typescriptreact",
  "json",
  "jsonc",
  "json5",
  "vue",
  "svelte",
  "astro",
  "css",
  "scss",
  "less",
  "html",
  "graphql",
  "handlebars",
  "yaml",
}

return {
  "stevearc/conform.nvim",
  opts = function(_, opts)
    opts.formatters = vim.tbl_deep_extend("force", opts.formatters or {}, {
      typstyle = {
        stdin = false,
        args = {
          "-i",
          "--wrap-text",
          "$FILENAME",
        },
      },
    })

    opts.formatters_by_ft = opts.formatters_by_ft or {}
    for _, ft in ipairs(oxfmt_filetypes) do
      opts.formatters_by_ft[ft] = { "oxfmt" }
    end

    opts.formatters_by_ft.markdown = { "oxfmt", "markdownlint-cli2", "markdown-toc" }
    opts.formatters_by_ft["markdown.mdx"] = { "oxfmt", "markdownlint-cli2", "markdown-toc" }
    opts.formatters_by_ft.java = { "google-java-format" }
    opts.formatters_by_ft.typst = { "typstyle" }
  end,
}
