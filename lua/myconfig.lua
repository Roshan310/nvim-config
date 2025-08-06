vim.opt.termguicolors = true

require("catppuccin").setup({
  flavour = "macchiato",
  integrations = {
    treesitter = true,
    -- lualine = true, 
    nvimtree = true, 
    native_lsp = { enabled = true },
  },
})

vim.cmd.colorscheme("catppuccin")

require("lualine").setup({
  options = {
    theme = "catppuccin",
    icons_enabled = true,
  },
})

require("nvim-tree").setup({
  view = {
    width = 30,
    side = "left",
    mappings = {
      list = {
        { key = "<C-n>", action = "toggle" }, -- We'll override this below
      },
    },
  },
})

require("nvim-treesitter.configs").setup({
  ensure_installed = "all",
  highlight = {
    enable = true,
  },
})
