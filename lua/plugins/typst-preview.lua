-- lua/plugins/typst-preview.lua
-- typst 文档的低延迟实时预览，基于 tinymist，编辑时预览会跟着增量刷新
-- 依赖 curl；首次加载会自动下载 tinymist / websocat 二进制到 nvim data 目录
return {
  "chomosuke/typst-preview.nvim",
  ft = "typst",
  version = "1.*",
  opts = {},
  keys = {
    { "<leader>pt", "<cmd>TypstPreviewToggle<cr>", ft = "typst", desc = "预览 Typst" },
  },
}
