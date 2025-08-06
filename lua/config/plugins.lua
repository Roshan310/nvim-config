return {
  { "folke/lazy.nvim" },

  -- Theme
  {
    "catppuccin/nvim",
    name = "catppuccin",
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = true,
        integrations = {
          nvimtree = true,
          treesitter = true,
          cmp = true,
          native_lsp = { enabled = true },
        },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- UI
  {
    "nvim-tree/nvim-web-devicons",
    config = function() require("nvim-web-devicons").setup { default = true } end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    config = function()
      require("nvim-tree").setup {
        renderer = {
          icons = {
            show = {
              file = true,
              folder = true,
              folder_arrow = true,
              git = true,
            },
          },
        },
      }
    end,
  },
  { "nvim-lualine/lualine.nvim", config = function() require("lualine").setup {} end },

  -- Autopairs
  { "windwp/nvim-autopairs", config = function() require("nvim-autopairs").setup {} end },

  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        highlight = { enable = true },
      }
    end,
  },

  -- Completion
  "L3MON4D3/LuaSnip",
  "saadparwaiz1/cmp_luasnip",
  "hrsh7th/cmp-path",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-nvim-lsp",
  {
    "hrsh7th/nvim-cmp",
    config = function()
      local cmp = require("cmp")
      cmp.setup {
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end
        },
        mapping = cmp.mapping.preset.insert({
          ["<Tab>"] = cmp.mapping.select_next_item(),
          ["<S-Tab>"] = cmp.mapping.select_prev_item(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }, {
          { name = "buffer" },
          { name = "path" },
        }),
      }
    end,
  },

 
  -- Git plugin
  {
  "lewis6991/gitsigns.nvim",
  config = function()
    require("gitsigns").setup()
  end,
},

-- Mason
{
  "williamboman/mason.nvim",
  lazy = false,
  config = function()
    require("mason").setup()
  end,
},

-- Mason LSP bridge
{
  "williamboman/mason-lspconfig.nvim",
  lazy = false,
  config = function()
    require("mason-lspconfig").setup {
      ensure_installed = { "lua_ls", "clangd" },
    }
  end,
},

-- LSP Config
{
  "neovim/nvim-lspconfig",
  config = function()
    require("config.lsp")  -- You will create this file next
  end,
},


}

