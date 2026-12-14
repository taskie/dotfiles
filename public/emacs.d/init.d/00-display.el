;;; 表示系

(custom-set-faces
 '(default ((t (:background unspecified :foreground unspecified))))
 '(highlight ((t (:background "#222" :foreground unspecified))))
 '(show-paren-match ((t (:background "#666" :foreground unspecified)))))

;; 列番号表示（行番号はデフォルトで表示される）
(column-number-mode 1)

;; 行強調表示
(global-hl-line-mode 1)

;; 対括弧強調表示（show-paren-mode は Emacs 28 からデフォルトで有効）
(setq show-paren-delay 0)

;; 起動画面
(setq inhibit-startup-screen t)
(setq initial-scratch-message "")

;; メニューバー等非表示
(unless window-system
  (menu-bar-mode -1))
;; daemon から開いた GUI のフレームでも消えるよう、window-system ではなく関数の有無で判断する
(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

;; 日付・時刻表示（全角文字が右端に来ないよう英語表記で）
(setq display-time-string-forms
      '((format "%s/%s/%s(%s) %s:%s" year month day dayname 24-hours minutes)
        load
        (if mail " Mail" "")))
(display-time)
