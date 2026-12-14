;;; 実行パス設定

;; exec-path は Emacs が外部コマンドを検索する際に使用するディレクトリのリスト。
;; 環境変数 PATH は M-! や compile から起動するシェルが使う。
;; macOS の GUI の Emacs はシェルの PATH を引き継がないので、Homebrew のコマンドを両方に足す。
;; Homebrew の置き場所は Apple Silicon では /opt/homebrew、Intel では /usr/local
(dolist (dir '("/usr/local/bin" "/opt/homebrew/bin"))
  (when (file-directory-p dir)
    (add-to-list 'exec-path dir)
    (unless (member dir (split-string (or (getenv "PATH") "") path-separator t))
      (setenv "PATH" (concat dir path-separator (getenv "PATH"))))))
