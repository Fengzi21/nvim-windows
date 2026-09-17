-- lua/plugins/lsp.lua
return {
  "neovim/nvim-lspconfig",
  -- 加上 VeryLazy：保证哪怕没打开任何 buffer（比如刚启动就跑 :checkhealth）
  -- nvim-lspconfig 自带的各 server 默认配置（vim.lsp.config）也已经注册好，
  -- 不会再出现 "config not found, ensure vim.lsp.config('xxx') was called" 的警告
  event = { "BufReadPre", "BufNewFile", "VeryLazy" },
  dependencies = {
    "mason.nvim",
    "mason-lspconfig.nvim",
    "saghen/blink.cmp", -- 需要拿 blink.cmp 提供的 capabilities 告诉 LSP 支持哪些补全能力
  },
  config = function()
    -- 2025年之后 mason-lspconfig v2 删掉了 setup_handlers/handlers，
    -- 改成配合 Neovim 0.11+ 原生的 vim.lsp.config() / vim.lsp.enable()。
    -- mason-lspconfig 装好某个 server 后会自动帮你调用 vim.lsp.enable()，
    -- 我们只需要用 vim.lsp.config() 声明每个 server 的具体配置就行，不用再手动 setup{} 了。

    local capabilities = require("blink.cmp").get_lsp_capabilities()

    -- '*' 是给所有 server 用的默认配置，之后每个 server 的配置会跟这份合并
    vim.lsp.config("*", {
      capabilities = capabilities,
    })

    -- 给 lua_ls 单独加点设置，会跟上面的默认配置自动合并（capabilities 依然生效）
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          diagnostics = { globals = { "vim" } }, -- 认识 vim 这个全局变量，不再报警告
        },
      },
    })

    -- 光标悬停在报错/警告上时自动弹出诊断信息
    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
    })

    -- 每个 LSP server 连接上 buffer 后才生效的快捷键
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
      callback = function(event)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = event.buf, desc = desc })
        end
        map("gd", vim.lsp.buf.definition, "跳转到定义")
        map("gr", vim.lsp.buf.references, "查看所有引用")
        map("gI", vim.lsp.buf.implementation, "跳转到实现")
        map("gy", vim.lsp.buf.type_definition, "跳转到类型定义")
        map("K", vim.lsp.buf.hover, "查看文档/悬浮提示")
        map("<leader>rn", vim.lsp.buf.rename, "重命名")
        map("<leader>ca", vim.lsp.buf.code_action, "代码操作")
        map("<leader>d", vim.diagnostic.open_float, "查看诊断详情")
        map("[d", vim.diagnostic.goto_prev, "上一个诊断")
        map("]d", vim.diagnostic.goto_next, "下一个诊断")
      end,
    })
  end,
}
