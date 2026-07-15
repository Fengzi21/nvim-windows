-- lua/plugins/treesitter.lua
return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("nvim-treesitter.configs").setup({
      -- 首次启动会自动下载并编译这些语言的 parser
      ensure_installed = {
        "lua", "vim", "vimdoc",
        "python", "javascript", "typescript", "tsx",
        "html", "css", "json", "yaml",
        "c", "cpp",
        "markdown", "markdown_inline",
        "bash",
      },
      auto_install = true,     -- 打开没装 parser 的语言文件时自动装
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
