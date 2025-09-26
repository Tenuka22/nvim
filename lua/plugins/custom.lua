return {
  -- Colorscheme
  {
    "dgox16/oldworld.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("oldworld").setup({ variant = "oled" })
      vim.cmd.colorscheme("oldworld")
    end,
  },

  -- Mason tools
  {
    "mason.nvim",
    opts = {
      ensure_installed = {
        "biome",
        "black",
        "goimports",
        "gofumpt",
        "gomodifytags",
        "impl",
        "delve",
        "js-debug-adapter",
      },
    },
  },

  -- Treesitter parsers
  {
    "nvim-treesitter",
    opts = {
      ensure_installed = { "go", "gomod", "gowork", "gosum", "ninja", "rst" },
    },
  },

  -- LSP Configuration
  {
    "nvim-lspconfig",
    opts = {
      servers = {
        -- Python: Use only ruff, disable others
        ruff = {},
        pyright = { enabled = false },
        basedpyright = { enabled = false },
        ruff_lsp = { enabled = false },

        -- TypeScript: Use vtsls, disable deprecated ones
        vtsls = {},
        tsserver = { enabled = false },
        ts_ls = { enabled = false },

        -- Tailwind
        tailwindcss = {
          filetypes_exclude = { "markdown" },
          settings = {
            tailwindCSS = {
              includeLanguages = {
                elixir = "html-eex",
                eelixir = "html-eex",
                heex = "html-eex",
              },
            },
          },
        },
      },
    },
  },

  -- Custom icons
  {
    "mini.icons",
    opts = {
      file = {
        [".go-version"] = { glyph = "", hl = "MiniIconsBlue" },
        [".node-version"] = { glyph = "", hl = "MiniIconsGreen" },
        ["package.json"] = { glyph = "", hl = "MiniIconsGreen" },
        ["tsconfig.json"] = { glyph = "", hl = "MiniIconsAzure" },
      },
      filetype = {
        gotmpl = { glyph = "󰟓", hl = "MiniIconsGrey" },
      },
    },
  },
}
