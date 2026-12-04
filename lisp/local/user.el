(setq
 ring-bell-function 'ignore
 create-lockfiles nil ; disable lockfiles
 make-backup-files nil ; disable backup files
 auto-save-default nil ; disable auto-save
 auto-save-list-file-prefix nil)

(setq display-line-numbers-type 'relative)

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode 1)

;(add-to-list 'default-frame-alist '(font . "Iosevka-20"))
(add-to-list 'default-frame-alist '(font . "Iosevka NFM-20"))

(setq-default indent-tabs-mode nil)
(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode . "awk")
                                (other . "bsd")))

(global-set-key (kbd "C-c C-SPC") #'completion-at-point)

;; Set the default language environment to UTF-8
(set-language-environment "UTF-8")
;(set-language-environment "Korean")

;; Prefer UTF-8 for all file operations and buffers
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)

(load-theme 'gruber-darker t)
;(load-theme 'doom-gruvbox t)
;(load-theme 'doom-nord t)
;(load-theme 'doom-nord-aurora t)

(provide 'local/user)
