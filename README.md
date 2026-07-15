# 从零手动配置 Neovim（Windows）

这套配置只包含最基础但完整可用的一套：文件树、模糊查找（Telescope）、语法高亮（Treesitter）、
LSP（智能提示/跳转/重命名）、补全（blink.cmp）、Git 状态显示、状态栏。没有任何"发行版"黑盒，
每个插件是干什么的、为什么加，都在对应文件的注释里写清楚了，方便你后续自己增删。

## 目录结构

```
nvim/
├── init.lua                  # 入口，只负责按顺序 require 各模块
├── lua/
│   ├── config/
│   │   ├── options.lua       # 基础设置（行号、缩进、剪贴板...）
│   │   ├── keymaps.lua       # 通用快捷键
│   │   ├── lazy.lua          # 引导安装 lazy.nvim 插件管理器
│   │   └── autocmds.lua      # 自动命令
│   └── plugins/
│       ├── colorscheme.lua   # 配色主题 tokyonight
│       ├── telescope.lua     # 模糊查找文件/文本
│       ├── treesitter.lua    # 语法高亮/缩进
│       ├── mason.lua         # LSP/工具安装器
│       ├── lsp.lua           # 把 LSP 接到 Neovim
│       ├── blink.lua         # 补全引擎
│       └── ui.lua            # 状态栏/文件树/git标记/自动括号/注释
```

## 第一步：安装依赖（PowerShell）

```powershell
winget install Neovim.Neovim
winget install Git.Git
winget install BurntSushi.ripgrep.MSVC   # Telescope 全文搜索依赖
winget install sharkdp.fd                # Telescope 查找文件依赖
winget install OpenJS.NodeJS.LTS         # 部分 LSP / 补全依赖需要
```

装完关闭并重新打开 PowerShell，让 PATH 生效，然后逐个确认：

```powershell
nvim --version
git --version
rg --version
fd --version
node --version
```

## 第二步：装 Nerd Font（图标显示，不装的话文件树/状态栏全是方块）

去 https://www.nerdfonts.com/font-downloads 下载 **JetBrainsMono Nerd Font**，
解压后双击 `.ttf` 安装，然后把终端（Windows Terminal 设置 -> 配置文件 -> 外观 -> 字体）
改成 `JetBrainsMono Nerd Font`。

## 第三步（可选但强烈建议）：装 C 编译器

`nvim-treesitter` 需要现场编译 parser，`telescope-fzf-native` 需要编译原生排序模块。
Windows 下最省事的是装 zig 当编译器：

```powershell
winget install zig.zig
```

如果嫌麻烦跳过这步也行，只是 Treesitter 会退化成自动下载预编译的 parser（大部分语言依然可用），
fzf-native 编译失败也不影响 Telescope 基本功能，只是排序算法慢一点点。

## 第四步：放置配置文件

把这个 `nvim` 文件夹里的全部内容，复制到：

```
%LOCALAPPDATA%\nvim\
```

在 PowerShell 里可以这样确认路径：

```powershell
echo $env:LOCALAPPDATA\nvim
```

如果之前有旧配置，先备份一下：

```powershell
Rename-Item $env:LOCALAPPDATA\nvim nvim.bak -ErrorAction SilentlyContinue
Rename-Item $env:LOCALAPPDATA\nvim-data nvim-data.bak -ErrorAction SilentlyContinue
```

## 第五步：首次启动

```powershell
nvim
```

第一次打开，`lazy.lua` 会自动 `git clone` 安装 lazy.nvim 本体，然后自动装齐
`lua/plugins/` 下声明的所有插件。装完后会弹出一个安装结果窗口，按 `q` 关掉即可。

## 第六步：检查环境

```
:checkhealth
```

重点看：
- `lazy` — 插件管理器状态是否正常
- `mason` — LSP 工具安装器状态
- `vim.lsp` — 是否有 LSP 客户端连上（这个要等你 `:Mason` 装好 server 并打开对应语言文件才会有）
- `provider` 里的 node — 如果报警告，运行 `npm install -g neovim` 消掉

## 第七步：装具体语言的 LSP

```
:Mason
```

打开后光标移到想装的工具上按 `i` 安装。`mason.lua` 里已经预设了几个常用的
（`lua_ls`, `pyright`, `ts_ls`, `clangd`, `html`, `cssls`, `jsonls`），启动时会自动装，
其他语言按需自己在 `:Mason` 界面里加，或者写进 `lua/plugins/mason.lua` 的 `ensure_installed` 里。

## 常用快捷键（Leader 键是空格）

| 按键 | 作用 |
|---|---|
| `<Space>ff` | 查找文件 |
| `<Space>fg` | 全文搜索 |
| `<Space>fb` | 查看已打开的 buffer |
| `<Space>e`  | 打开/关闭文件树 |
| `gd` | 跳转到定义（需要对应 LSP 已装好） |
| `gr` | 查看所有引用 |
| `K`  | 悬浮查看文档 |
| `<Space>rn` | 重命名 |
| `<Space>ca` | 代码操作（快速修复等） |
| `gc` + 动作 | 注释/取消注释（比如 `gcc` 注释当前行） |

按下 `<Space>` 等一下，`which-key` 会自动弹出当前能接的按键提示，不用死记。

## 后续怎么加新插件

在 `lua/plugins/` 下新建一个 `.lua` 文件，`return { "作者/插件名", ... }`，保存后
重新打开 nvim，lazy.nvim 会自动检测并安装，不需要改任何已有文件。想删插件同理，
删掉对应文件（或注释掉配置块）然后 `:Lazy clean`。
