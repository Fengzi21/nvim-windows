-- lua/plugins/ui.lua
-- 一些让编辑体验更好的小插件，跟 LSP/补全无关，单独归到一个文件方便管理
return {
  -- 底部状态栏
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    opts = { options = { theme = "tokyonight" } },
  },

  -- 按下 leader 键之后弹出快捷键提示，新手期非常有用，不用死记快捷键
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- 在行号旁边显示 Git 修改/新增/删除标记
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },

  -- 自动补全括号/引号
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  -- gc 快速注释/取消注释
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },

  -- 左侧文件树
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "打开/关闭文件树" },
    },
    opts = {},
  },
}
