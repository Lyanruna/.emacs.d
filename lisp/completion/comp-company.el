(use-package company
  :custom
  (company-minimum-prefix-length 1)
  ;(company-tooltip-align-annotations t)
  (company-idle-delay 0)
  
  :init
  (global-company-mode))

(provide 'completion/comp-company)
