-- lua/plugins/toggleterm.lua
-- 内置终端管理，可以浮动/水平/垂直打开，多个终端之间还能切换
return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = { "ToggleTerm", "TermExec" },
  keys = {
    { "<leader>tt", "<cmd>ToggleTerm direction=float<cr>", desc = "浮动终端" },
    { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "水平终端" },
    { "<leader>tv", "<cmd>ToggleTerm direction=vertical size=60<cr>", desc = "垂直终端" },
  },
  opts = {
    size = function(term)
      if term.direction == "horizontal" then
        return 15
      elseif term.direction == "vertical" then
        return math.floor(vim.o.columns * 0.4)
      end
    end,
    open_mapping = [[<c-\>]], -- 在任意模式下按 Ctrl+\ 快速开关上一个终端
    direction = "float",
    float_opts = { border = "curved" },
    shading_factor = 2, -- 浮动终端背景稍微变暗，跟编辑区区分开
    start_in_insert = true,
    persist_size = true,
    close_on_exit = true,
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    -- 终端窗口里也用 Esc / jk 快速回到 normal 模式，跟编辑区体验保持一致
    local function set_terminal_keymaps()
      local map = vim.keymap.set
      local bufopts = { buffer = 0 }
      map("t", "<esc>", [[<C-\><C-n>]], bufopts)
      map("t", "jk", [[<C-\><C-n>]], bufopts)
      map("t", "<C-h>", [[<Cmd>wincmd h<CR>]], bufopts)
      map("t", "<C-j>", [[<Cmd>wincmd j<CR>]], bufopts)
      map("t", "<C-k>", [[<Cmd>wincmd k<CR>]], bufopts)
      map("t", "<C-l>", [[<Cmd>wincmd l<CR>]], bufopts)
    end
    vim.api.nvim_create_autocmd("TermOpen", {
      pattern = "term://*toggleterm#*",
      callback = set_terminal_keymaps,
    })
  end,
}
