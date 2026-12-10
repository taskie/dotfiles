;;; popwin - 一時的なバッファを専用のポップアップウィンドウで表示

(use-package popwin
  :ensure nil
  :if (package-installed-p 'popwin)
  :config
  ;; popwin:special-display-config に合うバッファを popwin で表示する
  ;; （以前の display-buffer-function は Emacs 24 で廃止され、29 で削除された）
  (popwin-mode 1)

  ;; 大きな画面では横分割、小さな画面では縦分割にする
  (defun popwin-auto-set-popup-window-position ()
    (interactive)
    (let ((w (frame-width))
          (h (frame-height)))
      (setq popwin:popup-window-position
            (if (and (< 200 w)
                     (< h w))
                'right
              'bottom))))
  
  ;; popwin 表示時にフレームサイズに応じた表示位置を自動設定
  (define-advice popwin:display-buffer 
      (:before (&rest _args) popwin-auto-window-position)
    (popwin-auto-set-popup-window-position)))
