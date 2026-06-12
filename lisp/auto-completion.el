(use-package corfu
  :init
  (global-corfu-mode)

  :config
  (setq corfu-map (make-sparse-keymap))
  
  :bind
  (:map corfu-map
	("C-g" . corfu-quit)
	("M-n" . corfu-next)
	("M-p" . corfu-previous)
	("M-[" . corfu-first)
	("M-]" . corfu-last)
	("M-h" . corfu-info-documentation)
	("C-<return>" . corfu-insert))
  
  :custom
  (corfu-auto t)
  (corfu-auto-prefix 1)

  (corfu-max-width 100)
  (corfu-preview-current nil))

(global-set-key (kbd "C-<tab>") 'completion-at-point)

(provide 'auto-completion)
