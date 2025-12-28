return {

  -------------------------------------------------
  -- Key hints
  -------------------------------------------------
  { "folke/which-key.nvim", opts = {} },

  -------------------------------------------------
  -- Statusline
  -------------------------------------------------
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { options = { theme = "auto" } },
  },

  -------------------------------------------------
  -- Git signs
  -------------------------------------------------
  { "lewis6991/gitsigns.nvim", opts = {} },

  -------------------------------------------------
  -- Treesitter
  -------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      highlight = { enable = true },
      indent = { enable = true },
      ensure_installed = {
        "lua", "vim", "bash", "markdown", "markdown_inline",
        "json", "yaml", "toml", "typescript", "javascript",
        "python", "typst",
      },
    },
  },

  -------------------------------------------------
  -- Telescope
  -------------------------------------------------
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  -------------------------------------------------
  -- SchemaStore
  -------------------------------------------------
  { "b0o/SchemaStore.nvim", lazy = true },

  -------------------------------------------------
  -- Completion
  -------------------------------------------------
  { "hrsh7th/nvim-cmp", dependencies = { "hrsh7th/cmp-nvim-lsp", "L3MON4D3/LuaSnip" } },

  -------------------------------------------------
  -- LSP + Mason
  -------------------------------------------------
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
      "b0o/SchemaStore.nvim",
    },
    config = function()
      -- Suppress deprecated lspconfig notice
      local orig_notify = vim.notify
      vim.notify = function(msg, level, opts)
        if type(msg) == "string" and msg:match("require%('lspconfig'%)") and msg:match("deprecated") then
          return
        end
        return orig_notify(msg, level, opts)
      end

      -- Mason setup
      local mason_ok, mason = pcall(require, "mason")
      if mason_ok then mason.setup() end

      local mason_lsp_ok, mason_lsp = pcall(require, "mason-lspconfig")
      if not mason_lsp_ok then
        vim.notify("[LSP] mason-lspconfig not loaded")
        return
      end

      -- Ensure correct LSP config names
      mason_lsp.setup({
        ensure_installed = {
          "jsonls",   -- JSON
          "yamlls",   -- YAML
          "lua_ls",   -- Lua
          "ts_ls", -- TypeScript/JavaScript
          "pyright",  -- Python
        },
      })

      -- Completion capabilities
      local cmp_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
      local capabilities = cmp_ok and cmp_nvim_lsp.default_capabilities() or {}

      local server_map = {
        ["jsonls"] = "jsonls",
        ["yamlls"] = "yamlls",
        ["lua_ls"] = "lua_ls",
        ["pyright"] = "pyright",
        ["ts_ls"] = "ts_ls",
      }

      -- Server-specific settings
      local servers_settings = {
        jsonls = { settings = { json = { schemas = require("schemastore").json.schemas(), validate = true } } },
        yamlls = { settings = { yaml = { schemas = require("schemastore").yaml.schemas(), validate = true } } },
        lua_ls = { settings = { Lua = { diagnostics = { globals = { "vim" } } } } },
        ts_ls = {},
        pyright = {},
      }

      -- Safe setup handlers
      if mason_lsp.setup_handlers then
        mason_lsp.setup_handlers({
          function(server_name)
            local lspconfig_ok, lspconfig = pcall(require, "lspconfig")
            if not lspconfig_ok then return end

            if lspconfig[server_name] then
              local opts = vim.tbl_extend("force", servers_settings[server_name] or {}, { capabilities = capabilities })
              local ok, err = pcall(function() lspconfig[server_name].setup(opts) end)
              if not ok then
                vim.notify("[LSP] Failed to setup: " .. server_name .. "\n" .. tostring(err))
              end
            else
              vim.notify("[LSP] Unknown or unsupported server: " .. server_name)
            end
          end,
        })
      else
        vim.notify("[LSP] mason-lspconfig.setup_handlers not available")
      end
    end,
  },

  -------------------------------------------------
  -- Typst support
  -------------------------------------------------
  { "SeniorMars/typst.nvim", ft = "typst", opts = {} },

  -------------------------------------------------
  -- Markdown / Typst rendering
  -------------------------------------------------
  { "OXY2DEV/markview.nvim", ft = { "markdown", "typst" }, opts = {} },

  -------------------------------------------------
  -- OpenAPI / AsyncAPI preview
  -------------------------------------------------
  { "rusagaib/oas-preview.nvim", ft = { "yaml", "yml", "json" }, opts = { default_viewer = "redocly" } },

}
