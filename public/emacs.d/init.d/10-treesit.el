;;; tree-sitter のモード（Emacs 29 から）
;;; 文法ライブラリが入っている言語だけ切り替える。Emacs 28 と、文法がない言語は従来のモードのまま。
;;; 文法は M-x my-install-treesit で入る（git と C コンパイラが要る）

(defconst my-treesit-languages
  '((javascript (js-mode javascript-mode) js-ts-mode)
    (json (js-json-mode) json-ts-mode)
    (css (css-mode) css-ts-mode)
    (python (python-mode) python-ts-mode)
    (toml (conf-toml-mode toml-mode) toml-ts-mode)
    (yaml (yaml-mode) yaml-ts-mode)
    (go (go-mode) go-ts-mode)
    (gomod (go-dot-mod-mode) go-mod-ts-mode)
    (rust (rust-mode) rust-ts-mode))
  "tree-sitter のモードに切り替える言語。要素は (言語 切り替え元のモード tree-sitter のモード)。")

(defun my-treesit-remap ()
  "文法が入っている言語のモードを、tree-sitter のモードに切り替える。"
  (pcase-dolist (`(,lang ,modes ,ts-mode) my-treesit-languages)
    (when (and (treesit-language-available-p lang) (fboundp ts-mode))
      (dolist (mode modes)
        (add-to-list 'major-mode-remap-alist (cons mode ts-mode)))))
  ;; yaml-mode が入っていないと、.yaml に割り当たるモードがない（Emacs 30 まで）
  (when (and (treesit-language-available-p 'yaml) (fboundp 'yaml-ts-mode))
    (add-to-list 'auto-mode-alist '("\\.ya?ml\\'" . yaml-ts-mode))))

(defun my-install-treesit ()
  "`my-treesit-languages' の文法のうち、入っていないものを入れて切り替える。
Emacs 31 からは各モードのファイルが文法の入手先を持っている。Emacs 29・30 では入手先を聞かれる。"
  (interactive)
  (unless (and (fboundp 'treesit-available-p) (treesit-available-p))
    (user-error "この Emacs は tree-sitter に対応していない"))
  (pcase-dolist (`(,lang ,_modes ,ts-mode) my-treesit-languages)
    (unless (treesit-language-available-p lang)
      ;; モードのファイルを読み込むと、文法の入手先が treesit-language-source-alist に入る
      (when (fboundp ts-mode)
        (autoload-do-load (symbol-function ts-mode) ts-mode))
      (condition-case err
          (treesit-install-language-grammar lang)
        (error (message "install failed: %s: %s" lang (error-message-string err))))))
  (my-treesit-remap))

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  (my-treesit-remap))
