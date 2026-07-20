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
opt.sidescrolloff = 8         -- 光标离屏幕左右边缘保留的列数（wrap=false 时体验更好）
opt.splitright = true
opt.splitbelow = true
opt.wrap = false
opt.mouse = "a"                -- 允许鼠标操作（点击移动光标、拖动分屏边界等）
opt.showmode = false            -- 底部状态栏已经有模式信息了，命令行区不用再显示 -- INSERT --
opt.showcmd = true              -- 命令行区显示正在输入的按键序列，方便确认多键组合
opt.laststatus = 3              -- 全局状态栏（所有分屏共用一条，而不是每个分屏一条）
opt.showtabline = 2             -- 顶部标签栏常驻显示（配合 bufferline.nvim，否则只有开多个 tabpage 才会出现）
opt.pumheight = 10              -- 补全弹出菜单最多显示 10 行，超出部分滚动
opt.numberwidth = 2             -- 行号列宽度（默认 4，2 够用，省出更多编辑区）
opt.fillchars:append({ eob = " " }) -- 隐藏文件末尾之后的 ~ 符号
opt.conceallevel = 0            -- 不隐藏 markdown 等文件里的标记符号（如 ** _ 等），保持原文可见

-- 系统剪贴板（Windows 下用 win32yank 效果最好，见 README）
opt.clipboard = "unnamedplus"

-- 文件相关
opt.undofile = true           -- 持久化撤销历史，重启 nvim 也能撤销
opt.swapfile = false
opt.backup = false
opt.writebackup = false       -- 写入文件时不生成临时备份文件，避免部分程序误判文件被占用
opt.updatetime = 250          -- 影响 CursorHold 事件触发速度（诊断/悬浮提示）
opt.fileencodings = "utf-8,ucs-bom,gb18030,gbk,gb2312,cp936" -- 依次尝试的文件编码，兼容旧的 GBK 中文文件

-- 补全菜单
opt.completeopt = { "menu", "menuone", "noselect" }
opt.shortmess:append("c")     ---@diagnostic disable-line: param-type-mismatch -- 补全时不在命令行区刷一堆 match/pattern 提示

-- 按键行为
opt.whichwrap:append("<,>,[,],h,l") -- 光标在行首/行尾时，左右键和 h/l 可以跨行移动
opt.iskeyword:append("-")           -- 把 - 也算作单词的一部分（如 css 类名、变量名），方便 dw/ciw 等操作
opt.formatoptions:remove({ "c", "r", "o" }) -- 换行/开新行时不自动帮你续写注释符号（很多人觉得这个自动行为很烦）

-- Windows 下建议把 shell 设成 PowerShell（可选）
-- opt.shell = "pwsh"
-- opt.shellcmdflag = "-NoLogo -ExecutionPolicy RemoteSigned -Command"

-- 关掉用不到的 provider，消除 :checkhealth 里的相关警告
-- （以后要用 Perl/Ruby 插件的话，删掉对应这行再装好 ruby/perl 就行）
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0
