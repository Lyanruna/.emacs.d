(use-package org
  :hook ((org-mode . org-indent-mode)
         (org-mode . visual-line-mode))
  :custom
  (org-pretty-entities t)
  (org-hide-emphasis-markers t))

(use-package org-modern
  :after org
  :hook (org-mode . org-modern-mode))
  ;:custom
  ;(org-modern-star "replace"))

(use-package org-appear
  :after org
  :hook (org-mode . org-appear-mode))

(provide 'org/org-config)
