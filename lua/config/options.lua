-- lua/config/options.lua
-- 基础设置，纯 Neovim 内置选项，跟插件无关

local opt = vim.opt
local g = vim.g

-- Leader 键必须在加载任何插件之前设置
g.mapleader = " "
g.maplocalleader = " "

-- 行号
opt.number = true
opt.relativenumber = true

-- 缩进（默认 2 空格，按需改成 4）
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true

-- 搜索
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- 界面
opt.termguicolors = true      -- 真彩色，配色插件需要
opt.signcolumn = "yes"        -- 左侧留出 LSP 诊断图标的位置，避免文字跳动
opt.cursorline = true
opt.scrolloff = 8             -- 光标离屏幕上下边缘保留的行数
opt.splitright = true
opt.splitbelow = true
opt.wrap = false

-- 系统剪贴板（Windows 下用 win32yank 效果最好，见 README）
opt.clipboard = "unnamedplus"

-- 文件相关
opt.undofile = true           -- 持久化撤销历史，重启 nvim 也能撤销
opt.swapfile = false
opt.backup = false
opt.updatetime = 250          -- 影响 CursorHold 事件触发速度（诊断/悬浮提示）

-- 补全菜单
opt.completeopt = { "menu", "menuone", "noselect" }

-- Windows 下建议把 shell 设成 PowerShell（可选）
-- opt.shell = "pwsh"
-- opt.shellcmdflag = "-NoLogo -ExecutionPolicy RemoteSigned -Command"

-- 关掉用不到的 provider，消除 :checkhealth 里的相关警告
-- （以后要用 Perl/Ruby 插件的话，删掉对应这行再装好 ruby/perl 就行）
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0
