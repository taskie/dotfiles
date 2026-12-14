;;; eglot - LSPクライアント

(use-package eglot
  :ensure nil
  :if (package-installed-p 'eglot)
  :hook
  ((sh-mode bash-ts-mode python-mode python-ts-mode) . eglot-ensure)
  :config
  ;; LSP サーバーの出力を一度に読む量。Emacs 28・29 のデフォルト値（4096）では小さい
  (setq read-process-output-max (max read-process-output-max (* 1024 1024))))
