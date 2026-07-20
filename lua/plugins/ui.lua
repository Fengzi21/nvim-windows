-- lua/plugins/ui.lua
-- 一些让编辑体验更好的小插件，跟 LSP/补全无关，单独归到一个文件方便管理
return {
  -- 图标库：比 nvim-web-devicons 更快更轻量，且内置对 nvim-web-devicons API 的兼容层，
  -- 这样依赖 devicons 的插件（lualine、nvim-tree 等）不用改也能用
  {
    "echasnovski/mini.icons",
    lazy = true,
    version = false,
    opts = {},
    init = function()
      -- 让仍在 require("nvim-web-devicons") 的插件透明地用上 mini.icons
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
  },

  -- 底部状态栏
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "echasnovski/mini.icons" },
    event = "VeryLazy",
    opts = { options = { theme = "tokyonight" } },
  },

  -- 按下 leader 键之后弹出快捷键提示，新手期非常有用，不用死记快捷键
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "查找 (Telescope)" },
        { "<leader>s", group = "分屏" },
        { "<leader>t", group = "终端" },
        { "<leader>p", group = "预览" },
        { "<leader>b", group = "Buffer" },
      },
    },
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
    dependencies = { "echasnovski/mini.icons" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "打开/关闭文件树" },
    },
    opts = {},
  },
}
