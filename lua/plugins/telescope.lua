-- lua/plugins/telescope.lua
return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- native fzf 排序算法，速度明显更快；Windows 下需要能编译 C（见 README）
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  cmd = "Telescope",
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "查找文件" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "全文搜索" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "查看已打开 buffer" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "查找帮助文档" },
    { "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "最近打开的文件" },
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup({
      defaults = {
        mappings = {
          i = {
            ["<C-j>"] = "move_selection_next",
            ["<C-k>"] = "move_selection_previous",
          },
        },
      },
    })
    -- 如果 fzf-native 编译成功就启用，编译失败也不影响 telescope 本身能用
    pcall(telescope.load_extension, "fzf")
  end,
}
