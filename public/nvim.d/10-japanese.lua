-- カーソルを表示行で移動する。物理行移動は<C-n>, <C-p>
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
vim.keymap.set("n", "<Down>", "gj")
vim.keymap.set("n", "<Up>", "gk")

-- Shift_JIS・EUC-JP のファイルも開く。EUC-JP は cp932 の半角カナとしても読めてしまうので先に試す
vim.opt.fileencodings = { "ucs-bom", "utf-8", "euc-jp", "cp932", "latin1" }

-- 日本語の行の連結時には空白を入力しない。
vim.opt.formatoptions:append("mM")

-- ステータスライン
vim.opt.statusline = [[%<%f %m %r%h%w%{'['.(&fenc!=''?&fenc:&enc).']['.&ff.']'}%= (%v,%l)/%L%8P ]]
