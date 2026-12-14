;;; Customize の保存先

;; init.el は生成するファイルなので、Customize の保存先を分ける
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror 'nomessage)
