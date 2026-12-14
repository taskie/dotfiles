;;; tree-sitter のモード（Emacs 29 から）
;;; 文法ライブラリが入っている言語だけ切り替える。Emacs 28 と、文法がない言語は従来のモードのまま。
;;; 文法は M-x treesit-install-language-grammar で入る（git と C コンパイラが要る）

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  (dolist (spec '((javascript (js-mode javascript-mode) js-ts-mode)
                  (json (js-json-mode) json-ts-mode)
                  (css (css-mode) css-ts-mode)
                  (python (python-mode) python-ts-mode)
                  (toml (conf-toml-mode toml-mode) toml-ts-mode)
                  (yaml (yaml-mode) yaml-ts-mode)
                  (go (go-mode) go-ts-mode)
                  (rust (rust-mode) rust-ts-mode)))
    (pcase-let ((`(,lang ,modes ,ts-mode) spec))
      (when (and (treesit-language-available-p lang) (fboundp ts-mode))
        (dolist (mode modes)
          (add-to-list 'major-mode-remap-alist (cons mode ts-mode))))))
  ;; yaml-mode が入っていないと、.yaml に割り当たるモードがない（Emacs 30 まで）
  (when (and (treesit-language-available-p 'yaml) (fboundp 'yaml-ts-mode))
    (add-to-list 'auto-mode-alist '("\\.ya?ml\\'" . yaml-ts-mode))))
