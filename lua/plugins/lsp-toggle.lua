-- On-demand LSP toggle picker (renders via snacks.picker / vim.ui.select).
-- Add new presets to `presets` to make any LSP toggleable with custom settings.

local active_preset = {}
local active_ltex_lang = nil
local ltex_extra_initialized = false

---@param lang string
local function ensure_ltex_extra(lang)
  active_ltex_lang = lang
  local ltex_extra = require("ltex_extra")

  if not ltex_extra_initialized then
    ltex_extra.setup({
      load_langs = { lang },
      init_check = false,
      path = vim.fn.stdpath("data") .. "/ltex",
    })
    ltex_extra_initialized = true

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("LtexExtraAttach", { clear = true }),
      callback = function(event)
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client and client.name == "ltex_plus" and active_ltex_lang then
          vim.api.nvim_buf_call(event.buf, function()
            require("ltex_extra").reload({ active_ltex_lang })
          end)
        end
      end,
    })
  end
end

---@class OnDemandLspPreset
---@field id string
---@field server string
---@field label string
---@field config? vim.lsp.Config
---@field on_enable? fun()

---@type OnDemandLspPreset[]
local presets = {
  {
    id = "ltex_plus_fr",
    server = "ltex_plus",
    label = "LTeX Plus (French)",
    config = {
      settings = {
        ltex = {
          language = "fr",
          ["ltex-ls"] = { logLevel = "warning" },
        },
      },
    },
    on_enable = function()
      ensure_ltex_extra("fr")
    end,
  },
  {
    id = "ltex_plus_en",
    server = "ltex_plus",
    label = "LTeX Plus (English)",
    config = {
      settings = {
        ltex = {
          language = "en-US",
          ["ltex-ls"] = { logLevel = "warning" },
        },
      },
    },
    on_enable = function()
      ensure_ltex_extra("en-US")
    end,
  },
  {
    id = "harper_ls",
    server = "harper_ls",
    label = "Harper (English Grammar)",
  },
  {
    id = "typos_lsp",
    server = "typos_lsp",
    label = "Typos (Spell Checker)",
  },
}

local function is_preset_enabled(preset)
  if not vim.lsp.is_enabled(preset.server) then
    return false
  end
  return active_preset[preset.server] == nil or active_preset[preset.server] == preset.id
end

local function toggle_lsp_picker()
  local items = {}
  local seen_servers = {}

  for _, preset in ipairs(presets) do
    seen_servers[preset.server] = true
    table.insert(items, {
      preset = preset,
      server = preset.server,
      label = preset.label,
      enabled = is_preset_enabled(preset),
    })
  end

  -- Also include LSPs currently attached to this buffer so they can be toggled off
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    if not seen_servers[client.name] then
      seen_servers[client.name] = true
      table.insert(items, {
        server = client.name,
        label = client.name .. " (buffer)",
        enabled = vim.lsp.is_enabled(client.name),
      })
    end
  end

  vim.ui.select(items, {
    prompt = "Toggle LSP:",
    format_item = function(item)
      local status = item.enabled and "[ON] " or "[OFF]"
      return string.format("%s %s  (%s)", status, item.label, item.server)
    end,
  }, function(choice)
    if not choice then
      return
    end

    if choice.preset then
      local p = choice.preset
      if choice.enabled then
        vim.lsp.enable(p.server, false)
        active_preset[p.server] = nil
        vim.notify("Disabled " .. p.label)
      else
        if vim.lsp.is_enabled(p.server) then
          vim.lsp.enable(p.server, false)
        end
        if p.config then
          vim.lsp.config(p.server, p.config)
        end
        if p.on_enable then
          p.on_enable()
        end
        active_preset[p.server] = p.id
        vim.lsp.enable(p.server, true)
        vim.notify("Enabled " .. p.label)
      end
    else
      local next_state = not choice.enabled
      vim.lsp.enable(choice.server, next_state)
      vim.notify((next_state and "Enabled " or "Disabled ") .. choice.server)
    end
  end)
end

-- Keep all preset servers disabled at startup until toggled on
local disabled_servers = {}
for _, preset in ipairs(presets) do
  disabled_servers[preset.server] = { enabled = false }
end

return {
  {
    "barreiroleo/ltex_extra.nvim",
    lazy = true,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = disabled_servers,
    },
    init = function()
      vim.api.nvim_create_user_command("LspToggle", toggle_lsp_picker, {
        desc = "Toggle LSPs on demand",
      })
    end,
    keys = {
      { "<leader>uW", toggle_lsp_picker, desc = "Toggle LSP (On-Demand)" },
    },
  },
}
