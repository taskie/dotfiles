;;; クリップボード

;; kill した文字列は、端末ではクリップボードに送らない（GUI のフレームでは共有する）
(setq interprogram-cut-function
      (lambda (text)
        (when (display-graphic-p)
          (gui-select-text text))))

;; C-c c: 選択範囲をクリップボードに送る（端末では OSC 52）。貼り付けは端末の機能で行う
(defun my-copy-to-clipboard (beg end)
  "Send the selected region to the clipboard (OSC 52 on a terminal)."
  (interactive "r")
  (if (not (use-region-p))
      (message "No text selected")
    (let ((text (buffer-substring-no-properties beg end)))
      (if (display-graphic-p)
          (gui-set-selection 'CLIPBOARD text)
        (send-string-to-terminal
         (concat "\e]52;c;" (base64-encode-string (encode-coding-string text 'utf-8) t) "\e\\")))
      (deactivate-mark)
      (message "Copied to clipboard (OSC 52)"))))

(global-set-key (kbd "C-c c") 'my-copy-to-clipboard)
