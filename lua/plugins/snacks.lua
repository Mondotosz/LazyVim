local in_zellij = vim.env.ZELLIJ ~= nil

return {
  "snacks.nvim",
  opts = {
    -- disabled in config/options.lua
    -- scroll = { enabled = false },

    -- styles = {
    --   snack_image = {
    --     row = 1,
    --     col = 1,
    --     focusable = false,
    --     backdrop = false,
    --     border = true,
    --     relative = "editor",
    --   },
    -- },

    image = {
      enabled = true,
      force = in_zellij,
      doc = {
        enabled = true,
        -- inline = vim.env.ZELLIJ ~= nil,
        float = true,
        max_width = 100,
        max_height = 20,
      },
    },

    ------@class snacks.notifier.Config
    ---notifier = {
    ---  keep = function(notif)
    ---    return notif.msg ~= "jdtls: -32603: Internal error."
    ---  end,
    ---},
  },
}
