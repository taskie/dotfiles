;;; flymake - 構文チェック（Emacs に同梱。eglot の診断もここに出る）

(use-package flymake
  :ensure nil
  :hook (prog-mode . flymake-mode)
  :config
  ;; M-n: 次のエラーにジャンプ
  (define-key flymake-mode-map (kbd "M-n") 'flymake-goto-next-error)
  ;; M-p: 前のエラーにジャンプ
  (define-key flymake-mode-map (kbd "M-p") 'flymake-goto-prev-error))
