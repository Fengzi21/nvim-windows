-- lua/config/lazy.lua
-- 引导安装 lazy.nvim（如果本地没有就自动 git clone），然后加载 lua/plugins/ 下所有插件配置

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "lazy.nvim 下载失败:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    return
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- 自动加载 lua/plugins/ 目录下每一个文件，
    -- 每个文件 return 一个（或一组）插件 spec
    { import = "plugins" },
  },
  install = { colorscheme = { "tokyonight" } },
  checker = { enabled = true, notify = false }, -- 后台检查插件更新，不弹通知
  change_detection = { notify = false },
})
