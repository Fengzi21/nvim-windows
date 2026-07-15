-- init.lua
-- 入口文件：只负责按顺序加载各模块，不写具体配置

require("config.options")   -- 基础设置（行号、缩进、系统剪贴板等）
require("config.keymaps")   -- 快捷键
require("config.lazy")      -- 插件管理器 lazy.nvim（会引导安装并加载 lua/plugins/*.lua）
require("config.autocmds")  -- 自动命令
