(use-package lsp-mode
  :init
  ;; set prefix for lsp-command-keymap (few alternatives - "C-l", "C-c l")
  (setq lsp-keymap-prefix "C-c l")
  :hook (;; replace XXX-mode with concrete major-mode(e. g. python-mode)
         (c-mode . lsp)
         (c++-mode . lsp)
         (rust-mode . lsp)
         (zig-mode . lsp)
         (java-mode . lsp)
         (kotlin-mode . lsp)
         (python-mode . lsp)
         (gdscript-mode . lsp))
         ;; if you want which-key integration
         ;;(lsp-mode . lsp-enable-which-key-integration))
  :commands lsp

  :custom
  (lsp-auto-guess-root t)
  (lsp-enable-on-type-formatting nil)
  (lsp-eldoc-enable-hover nil)
  (lsp-signature-auto-activate nil)
  (lsp-enable-links nil)
  (lsp-headerline-breadcrumb-enable nil))

;; optionally
(use-package lsp-ui
  :commands lsp-ui-mode
  
  :custom
  (lsp-ui-sideline-enable t)
  (lsp-ui-sideline-show-diagnostics t)
  (lsp-ui-sideline-delay 0)
  (lsp-ui-sideline-diagnostic-max-lines 20))

(use-package lsp-treemacs :commands lsp-treemacs-errors-list)

;; optionally if you want to use debugger
;(use-package dap-mode)
;; (use-package dap-LANGUAGE) to load the dap adapter for your language

(provide 'lsp/lsp)
