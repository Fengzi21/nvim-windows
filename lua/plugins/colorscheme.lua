-- lua/plugins/colorscheme.lua
return {
  "folke/tokyonight.nvim",
  lazy = false,   -- 配色主题要立刻加载，不能懒加载
  priority = 1000, -- 保证比其他插件先加载完
  config = function()
    require("tokyonight").setup({
      style = "night", -- storm | moon | night | day
      transparent = true, -- 编辑区背景透明，跟终端本身的背景/背景图透出来
      styles = {
        sidebars = "transparent", -- 文件树、help窗口等侧边栏也透明
        floats = "transparent",   -- 悬浮窗（比如 K 弹出的文档）也透明
      },
    })
    vim.cmd.colorscheme("tokyonight")

    -- 状态栏(lualine)、行号列不受 tokyonight 的 transparent 选项控制，
    -- 得自己把这几个高亮组的背景清掉才能真正做到全透明
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
    vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
    vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
  end,
}
