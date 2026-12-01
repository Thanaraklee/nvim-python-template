return {
  {
    "ajbucci/ipynb.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "neovim/nvim-lspconfig",
      "nvim-tree/nvim-web-devicons", -- optional, for language icons
      "folke/snacks.nvim",           -- optional, for inline images
    },
    config = function()
      require("ipynb").setup()
      vim.treesitter.language.register("python", "ipynb")
    end,
    opts = {},
  }
}
