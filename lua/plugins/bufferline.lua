-- lua/plugins/bufferline.lua
-- 在标签栏（顶部）把所有打开的 buffer 显示成一排标签，效果类似 VSCode 的多标签页
-- 注意这和 vim 原生的 tabpage 不是一回事：这里显示的是"打开的文件"，
-- 而不是原生 tab（原生 tab 是一整套窗口布局，日常很少用得到）
return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "echasnovski/mini.icons" },
  event = "VeryLazy",
  opts = {
    options = {
      mode = "buffers",
      diagnostics = "nvim_lsp", -- 标签上显示 LSP 诊断数量
      offsets = {
        {
          filetype = "NvimTree",
          text = "文件树",
          highlight = "Directory",
          separator = true,
        },
      },
      always_show_bufferline = true,
    },
  },
  keys = {
    { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "上一个 buffer" },
    { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "下一个 buffer" },
    { "<leader>bp", "<cmd>BufferLinePick<cr>", desc = "跳转到指定 buffer" },
    { "<leader>bc", "<cmd>BufferLineCloseOthers<cr>", desc = "关闭其他 buffer" },
    { "<leader>bd", "<cmd>bdelete<cr>", desc = "关闭当前 buffer" },
  },
}
