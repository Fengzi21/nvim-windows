-- lua/plugins/blink.cmp.lua
-- blink.cmp: 用 Rust 写的补全引擎，比 nvim-cmp 更快，配置也更简单
return {
  "saghen/blink.cmp",
  version = "*", -- 用发行版本，会自动下载对应平台的预编译二进制（含 Windows）
  dependencies = { "rafamadriz/friendly-snippets" },
  event = "InsertEnter",
  opts = {
    keymap = { preset = "default" }, -- <C-space> 触发补全，<Tab>/<S-Tab> 切换候选，<CR> 确认
    appearance = {
      nerd_font_variant = "mono",
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    completion = {
      documentation = { auto_show = true },
    },
  },
  opts_extend = { "sources.default" },
}
