(setq
 ring-bell-function 'ignore
 create-lockfiles nil ; disable lockfiles
 make-backup-files nil ; disable backup files
 auto-save-list-file-prefix nil) ; disable auto-save

(setq display-line-numbers-type 'relative)

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode 1)

(add-to-list 'default-frame-alist `(font . "Iosevka-20"))

(ido-mode 1)
(ido-everywhere 1)

(setq-default indent-tabs-mode nil)
(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode . "awk")
                                (other . "bsd")))
