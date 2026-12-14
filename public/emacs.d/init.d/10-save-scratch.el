;;; scratchバッファの自動保存と復元

(defconst my-scratch-file (locate-user-emacs-file "scratch")
  "*scratch* バッファの内容を保存するファイル。")

;; *scratch* バッファの内容をファイルに保存する。*scratch* がなければ何もしない
(defun my-save-scratch ()
  (when-let* ((buf (get-buffer "*scratch*")))
    (with-current-buffer buf
      (let ((coding-system-for-write 'utf-8-unix))
        (write-region nil nil my-scratch-file nil 'silent)))))

;; Emacs 終了時に *scratch* バッファを自動保存（kill-emacs で止めたときも）
(add-hook 'kill-emacs-hook #'my-save-scratch)

;; 前回保存した *scratch* バッファの内容を復元する
(defun my-restore-scratch ()
  (let ((buf (get-buffer "*scratch*")))
    (when (and buf (file-exists-p my-scratch-file))
      (with-current-buffer buf
        (erase-buffer)
        (insert-file-contents my-scratch-file)))))

;; Emacs 起動時に *scratch* バッファの内容を復元
(my-restore-scratch)
