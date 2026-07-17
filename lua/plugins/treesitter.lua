-- lua/plugins/treesitter.lua
-- 注意：nvim-treesitter 在 2026 年初做了一次重写，默认分支从 master 换成了 main，
-- 旧的 require("nvim-treesitter.configs").setup{...} 那一套 API 被整个删掉了。
-- 新版只负责"装 parser"这一件事，高亮/缩进要自己在 FileType 事件里手动开启。
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false, -- 新版建议不要懒加载，否则 install() 可能来不及跑
  config = function()
    local ensure_installed = {
      "lua", "vim", "vimdoc",
      "python", "javascript", "typescript", "tsx",
      "html", "css", "json", "yaml",
      "c", "cpp",
      "markdown", "markdown_inline",
      "bash",
    }

    -- 首次启动会自动下载并编译这些语言的 parser（相当于旧版的 ensure_installed）
    require("nvim-treesitter").install(ensure_installed)

    -- 新版不再有 auto_install/highlight/indent 这些开关，
    -- 改成打开文件时手动调用 Neovim 内置的 vim.treesitter.start()。
    -- pcall 包一层是因为：万一这个文件类型的 parser 还没装好/装失败，
    -- 不希望它直接报错炸掉，只是退化成没有 treesitter 高亮而已。
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "*",
      callback = function()
        pcall(vim.treesitter.start)
        -- 用 treesitter 提供缩进算法（等价于旧版的 indent = { enable = true }）
        pcall(function()
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end)
      end,
    })
  end,
}
