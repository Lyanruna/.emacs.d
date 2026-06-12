;; lsp
(use-package lsp-mode
  :init
  (setq lsp-keymap-prefix "C-c l")
  :hook (;; replace XXX-mode with concrete major-mode(e. g. python-mode)
	 (c-mode   . lsp)
	 (c++-mode . lsp))
  :commands lsp)

;; optionally
(use-package lsp-ui
  :commands lsp-ui-mode)

(provide 'lsp)
