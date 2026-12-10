;;; パッケージ管理設定
;;; use-package を使う 10- 以降の設定より前に置く。
;;; インストール済みのパッケージは Emacs 27 から init.el の前に有効化されるので、
;;; package-initialize は呼ばない。

;; package.el をロード
(require 'package)

;; パッケージリポジトリの設定（gnu と nongnu は Emacs 28 からデフォルトで入っている）
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; use-package は Emacs 29 から同梱されている。Emacs 28 では M-x my-install で入れて
;; 再起動するまで、use-package の設定を読み飛ばす
(unless (fboundp 'use-package)
  (message "use-package がないので、use-package での設定を読み飛ばす（M-x my-install で入る）")
  (defmacro use-package (&rest _args) nil))
