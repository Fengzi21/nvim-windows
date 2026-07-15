-- lua/config/keymaps.lua
-- 与具体插件无关的基础快捷键。插件自己的快捷键写在各自的 plugins/*.lua 里，
-- 这样以后删插件时顺手就把对应快捷键也删了，不会散落一地找不到。

local map = vim.keymap.set

-- 更方便地退出插入模式
map("i", "jk", "<Esc>", { desc = "退出插入模式" })

-- 窗口间移动
map("n", "<C-h>", "<C-w>h", { desc = "移动到左边窗口" })
map("n", "<C-l>", "<C-w>l", { desc = "移动到右边窗口" })
map("n", "<C-j>", "<C-w>j", { desc = "移动到下边窗口" })
map("n", "<C-k>", "<C-w>k", { desc = "移动到上边窗口" })

-- 窗口管理
map("n", "<leader>sv", "<C-w>v", { desc = "垂直分屏" })
map("n", "<leader>sh", "<C-w>s", { desc = "水平分屏" })
map("n", "<leader>se", "<C-w>=", { desc = "分屏等宽" })
map("n", "<leader>sx", ":close<CR>", { desc = "关闭当前分屏" })

-- 取消搜索高亮
map("n", "<leader>nh", ":nohl<CR>", { desc = "清除搜索高亮" })

-- 缓冲区(buffer)切换
map("n", "<S-l>", ":bnext<CR>", { desc = "下一个 buffer" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "上一个 buffer" })

-- 保持选中并整体缩进（visual 模式下按 < > 不会退出选中）
map("v", "<", "<gv")
map("v", ">", ">gv")
