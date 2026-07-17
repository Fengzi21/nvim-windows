-- lua/plugins/mason.lua
-- Mason 负责下载/管理 LSP server、formatter、linter 本身的可执行文件
-- （相当于给 Neovim 用的迷你包管理器），跟 lspconfig 是两码事：
-- Mason 装"工具"，lspconfig 负责把工具接到 Neovim 的 LSP 客户端上。
return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    config = true, -- 等价于 require("mason").setup()
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    opts = {
      -- 这里列出的 LSP server 会在启动时自动确保已安装
      -- 名字对照表：https://github.com/williamboman/mason-lspconfig.nvim#available-lsp-servers
      ensure_installed = {
        "lua_ls",       -- Lua
        "pyright",      -- Python
        "ts_ls",        -- TypeScript / JavaScript
        "clangd",       -- C / C++
        "html",
        "cssls",
        "jsonls",
      },
      -- v2 版本用这个代替旧的 automatic_installation：
      -- 装好的 server 会自动调用 vim.lsp.enable()，不用我们再手动接线
      automatic_enable = true,
    },
  },
}
