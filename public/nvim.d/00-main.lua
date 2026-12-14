-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

-- Mouse
vim.opt.mouse = "a"

-- Clipboard
-- ヤンクはクリップボードと共有せず、"+y のときだけ OSC 52 で送る。
-- "+p は端末からの読み出しを待たず、最後に "+y した内容を貼り付ける
do
  local osc52 = require("vim.ui.clipboard.osc52")
  local yanked = {}
  local function copy(reg)
    local send = osc52.copy(reg)
    return function(lines, regtype)
      yanked[reg] = { lines, regtype }
      send(lines)
    end
  end
  local function paste(reg)
    return function()
      return yanked[reg] or { {}, "v" }
    end
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = copy("+"), ["*"] = copy("*") },
    paste = { ["+"] = paste("+"), ["*"] = paste("*") },
  }
end

-- Command-line completion
vim.opt.wildmode = "list:full"

-- Matching
vim.opt.showmatch = true
vim.opt.matchtime = 1

-- Cursor line（色は Neovim 0.10 からのデフォルトの配色に任せる）
vim.opt.cursorline = true

-- Completion
vim.opt.completeopt = "menu"

-- Auto write
vim.opt.autowrite = true
