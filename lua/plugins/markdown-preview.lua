-- lua/plugins/markdown-preview.lua
-- 在浏览器里实时预览 markdown，编辑区改动会同步刷新
return {
  "iamcco/markdown-preview.nvim",
  ft = { "markdown" }, -- 只在打开 markdown 文件时才加载
  cmd = { "MarkdownPreviewToggle", "MarkdownPreviewStart", "MarkdownPreviewStop" },
  -- 首次安装时执行一次，下载预览要用到的 npm 依赖（需要本机装了 node/npm）
  build = function()
    vim.fn["mkdp#util#install"]()
  end,
  init = function()
    vim.g.mkdp_filetypes = { "markdown" }
    vim.g.mkdp_auto_close = false -- 切走 buffer 时不自动关闭预览窗口
  end,
  keys = {
    { "<leader>pm", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "预览 Markdown" },
  },
}
