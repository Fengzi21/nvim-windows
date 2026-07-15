-- lua/plugins/colorscheme.lua
return {
  "folke/tokyonight.nvim",
  lazy = false,   -- 配色主题要立刻加载，不能懒加载
  priority = 1000, -- 保证比其他插件先加载完
  config = function()
    require("tokyonight").setup({
      style = "night", -- storm | moon | night | day
    })
    vim.cmd.colorscheme("tokyonight")
  end,
}
