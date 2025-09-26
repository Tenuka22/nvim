return {
  {
    "dgox16/oldworld.nvim",
    lazy = false, -- load immediately
    priority = 1000, -- load before other UI stuff
    config = function()
      require("oldworld").setup({
        variant = "oled", -- set OLED variant
      })

      vim.cmd.colorscheme("oldworld")
    end,
  },
}
