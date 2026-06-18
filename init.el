(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(add-to-list 'load-path "~/.emacs.d/lisp")

;; Set the default language environment to UTF-8
(set-language-environment "UTF-8")

;; Prefer UTF-8 for all file operations and buffers
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-buffer-file-coding-system 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(set-selection-coding-system 'utf-8)
(setq locale-coding-system 'utf-8)
(setq default-file-name-coding-system 'utf-8)
(setq-default buffer-file-coding-system 'utf-8)

(setq default-process-coding-system '(utf-8 . utf-8))

;; Configure clipboard selection coding based on the OS
(set-selection-coding-system 
 (if (eq system-type 'windows-nt) 'utf-16-le 'utf-8))

;;; use-package
;; Install use-package if not installed
(eval-and-compile
  (unless (and (fboundp 'package-installed-p)
               (package-installed-p 'use-package))
    (package-refresh-contents) ; update archives
    (package-install 'use-package)) ; grab the newest use-package
  (if init-file-debug
      (setq use-package-compute-statistics t)
    (setq use-package-compute-statistics nil))
  (require 'use-package))

;; Configure use-package
(use-package use-package
  :custom
  (use-package-verbose t)
  (use-package-always-ensure t))  ; :ensure t by default
  ;;(use-package-always-defer nil) ; :defer t by default
  ;;(use-package-expand-minimally t)
  ;;(use-package-enable-imenu-support t))

;;;; no-littering
(use-package no-littering               ; Keep .emacs.d clean
  :custom
  (no-littering-var-directory (expand-file-name "data/" user-emacs-directory))
  (no-littering-etc-directory (expand-file-name "config/" user-emacs-directory))
  :config
  (require 'recentf)
  (add-to-list 'recentf-exclude no-littering-var-directory)
  (add-to-list 'recentf-exclude no-littering-etc-directory)

  ;; Move this in its own thing
  (setq
   create-lockfiles nil
   delete-old-versions t
   kept-new-versions 6
   kept-old-versions 2
   version-control t)

  (setq
   backup-directory-alist
   `((".*" . ,(no-littering-expand-var-file-name "backup/")))
   auto-save-file-name-transforms
   `((".*" ,(no-littering-expand-var-file-name "auto-save/") t))))

;;;; expand-region
(use-package expand-region
  :bind (("C-=" . er/expand-region) ; "C-S-SPC"
         ("C--" . er/contract-region)
         ("C-(" . er/mark-outside-pairs)
         ("C-)" . er/mark-inside-pairs)))

;;;; custom-themes
(use-package gruber-darker-theme)
(use-package gruvbox-theme)
(use-package ayu-theme)
(use-package doom-themes)
(use-package nord-theme)

(load-theme 'gruber-darker t)

(use-package smex
  :bind
  ("M-x" . smex)
  ("C-c C-c M-x" .  execute-extended-command))


(use-package multiple-cursors
  :bind
  ("C-S-c C-S-c" . mc/edit-lines)
  ("C->"         . mc/mark-next-like-this)
  ("C-<"         . mc/mark-previous-like-this)
  ("C-c C-<"     . mc/mark-all-like-this)
  ("C-\""        . mc/skip-to-next-like-this)
  ("C-:"         . mc/skip-to-previous-like-this))

;(require 'lsp)
(require 'auto-completion)
(require 'utils)

(provide 'init)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
