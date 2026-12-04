;;;; expand-region
(use-package expand-region
  :bind (("C-=" . er/expand-region) ; "C-S-SPC"
         ("C--" . er/contract-region)
         ("C-(" . er/mark-outside-pairs)
         ("C-)" . er/mark-inside-pairs)))

(use-package multiple-cursors
  :bind
  ("C-S-c C-S-c" . mc/edit-lines)
  ("C->"         . mc/mark-next-like-this)
  ("C-<"         . mc/mark-previous-like-this)
  ("C-c C-<"     . mc/mark-all-like-this)
  ("C-\""        . mc/skip-to-next-like-this)
  ("C-:"         . mc/skip-to-previous-like-this))

;(use-package flycheck
;  :hook
;  (after-init . global-flycheck-mode)
;  ;(after-init . global-flycheck-annotate-mode)
;
;  :config
;  (global-flycheck-lsp-mode))

(provide 'programming/programming)
