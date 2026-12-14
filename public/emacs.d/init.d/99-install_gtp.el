(defun my-install ()
  "下の一覧のパッケージのうち、入っていないものを入れる。"
  (interactive)

  (let ((installing-package-list
    '(
      ;; Emacs 29 からは同梱されているので、Emacs 28 でだけ入る
      use-package

      diminish
      popup

      counsel
      ivy
      ivy-hydra
      swiper

      magit
      popwin
      recentf-ext
      sequential-command
      undo-tree
      volatile-highlights

      markdown-mode

      {{if .allplugins}}
      go-mode
      nginx-mode
      php-mode
      rust-mode
      web-mode
      yaml-mode
      {{end}}
      )))

  ;; インストールされていないパッケージのリストを作成
  (let ((not-installed '()))
    (dolist (pkg installing-package-list)
      (unless (package-installed-p pkg)
        (setq not-installed (cons pkg not-installed))))
    
    ;; インストールされていないパッケージがあればインストール
    (when not-installed
      (package-refresh-contents)
      (dolist (pkg (reverse not-installed))
        (condition-case err
            (package-install pkg)
          (error (message "install failed: %s: %s" pkg (error-message-string err)))))))))
