-- lua/plugins/lsp.lua
return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "mason.nvim",
    "mason-lspconfig.nvim",
    "saghen/blink.cmp", -- 需要拿 blink.cmp 提供的 capabilities 告诉 LSP 支持哪些补全能力
  },
  config = function()
    local lspconfig = require("lspconfig")

    -- 让 LSP 知道我们有 blink.cmp 提供的补全能力（比如 snippet 支持等）
    local capabilities = require("blink.cmp").get_lsp_capabilities()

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
        map("K", vim.lsp.buf.hover, "查看文档/悬浮提示")
        map("<leader>rn", vim.lsp.buf.rename, "重命名")
        map("<leader>ca", vim.lsp.buf.code_action, "代码操作")
        map("<leader>d", vim.diagnostic.open_float, "查看诊断详情")
        map("[d", vim.diagnostic.goto_prev, "上一个诊断")
        map("]d", vim.diagnostic.goto_next, "下一个诊断")
      end,
    })

    -- mason-lspconfig 会自动帮每个装好的 server 调用 lspconfig[server].setup{}
    -- 这里用 handlers 统一注入 capabilities；个别 server 想单独定制配置也可以单写一个 handler
    require("mason-lspconfig").setup_handlers({
      function(server_name)
        lspconfig[server_name].setup({
          capabilities = capabilities,
        })
      end,

      ["lua_ls"] = function()
        lspconfig.lua_ls.setup({
          capabilities = capabilities,
          settings = {
            Lua = {
              diagnostics = { globals = { "vim" } }, -- 认识 vim 这个全局变量，不再报警告
            },
          },
        })
      end,
    })
  end,
}
