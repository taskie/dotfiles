-- カーソルを表示行で移動する。物理行移動は<C-n>, <C-p>
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
vim.keymap.set("n", "<Down>", "gj")
vim.keymap.set("n", "<Up>", "gk")

-- 日本語の行の連結時には空白を入力しない。
vim.opt.formatoptions:append("mM")

-- ステータスライン
vim.opt.statusline = [[%<%f %m %r%h%w%{'['.(&fenc!=''?&fenc:&enc).']['.&ff.']'}%= (%v,%l)/%L%8P ]]
