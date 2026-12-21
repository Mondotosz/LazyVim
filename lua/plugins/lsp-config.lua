return {
  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      inlay_hints = {
        enabled = true,
      },
      setup = {
        clangd = function(_, opts)
          opts.capabilities.offsetEncoding = { "utf-16" }
        end,
      },
      servers = {
        hyprls = {
          filetypes = { "hyprlang", "*.hl", "hypr*.conf", ".config/hypr/*.conf", ".config/hypr/**/*.conf" },
        },
        tailwindcss = {
          filetypes_include = { "vue" },
        },
        oxlint = {
          mason = false,
          settings = {
            fixKind = "all",
          },
        },
        oxfmt = {
          enabled = false,
        },
        tinymist = {
          cmd_env = {
            TINYMIST_LOG = "warn,tinymist=warn",
          },
          settings = {
            -- Configure formatting and wrapping here
            formatterMode = "typstyle", -- or "typst-fmt"
            formatterPrintWidth = 80,
            formatterProseWrap = true,
            projectResolution = "lockDatabase",
            -- exportPdf = "onSave",
            -- If tinymist supports specific wrapping width in the future,
            -- it would go here.
          },
        },
        taplo = {
          settings = {
            evenBetterToml = {
              configure_options = {
                include = { "~/.config/**" },
              },
            },
          },
        },
      },
      diagnostics = {
        virtual_text = false,
      },
    },
  },
}
