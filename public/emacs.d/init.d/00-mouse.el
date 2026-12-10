;;; マウス設定

(unless (display-graphic-p)
  ;; ホイールで 1 行ずつ、マウスの下のウィンドウをスクロールする
  (setq mouse-wheel-scroll-amount '(1 ((shift) . 1)))
  (setq mouse-wheel-progressive-speed nil)
  (setq mouse-wheel-follow-mouse t)

  ;; マウスサポートを有効化
  (xterm-mouse-mode 1)
  ;; emacs-nox では mwheel が読み込まれていないので、明示的に有効にする。
  ;; ホイールは Emacs 29 までは <mouse-4>/<mouse-5>、30 からは <wheel-up>/<wheel-down> として
  ;; 届き、どちらも mouse-wheel-mode が mwheel-scroll に割り当てる。
  (mouse-wheel-mode 1))
