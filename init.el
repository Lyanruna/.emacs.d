(add-to-list 'load-path "~/.emacs.d/lisp")

(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(straight-use-package 'use-package)
(setq straight-use-package-by-default t)

(use-package no-littering)

(require 'core/core)
(require 'completion/comp-corfu)
;(require 'completion/comp-company)
(require 'completion/comp-vertico)
(require 'completion/comp-orderless)
(require 'programming/programming)
(require 'programming/proj-management)
(require 'lsp/lsp)
(require 'lsp/java-lsp)
;(require 'lsp/python-pyright)
(require 'languages/rust)
(require 'languages/zig)
(require 'languages/gdscript)
(require 'languages/kotlin)
(require 'languages/cmake)
(require 'org/org-config)
(require 'ui/themes)
(require 'utils/utils)
(require 'local/user)
