;;; pgm.el --- Package manager -*- lexical-binding: t; -*-

;; Copyright (C) 2024 Bruce Wen

;; Author: Bruce Wen <wenijinew@gmail.com>
;; URL: https://github.com/wenijinew
;; Version: 0.0.1
;; Keywords: Package Manager
;; Package-Requires: ((emacs "28.3"))

;;; Commentary:

;;; Code:
(defgroup pgm nil
  "Package manager"
  :group 'emacs)

(defvar emx/USER_REPO_ROOT (getenv "USER_REPO_ROOT"))

(defun pgm/pkg-mgmt()
  "Package management function."
  (require 'package)
  (setq package-archives '(("melpa" . "https://melpa.org/packages/")
                           ("org" . "https://orgmode.org/elpa/")
                           ("elpa" . "https://elpa.gnu.org/packages/")))
  (eval-when-compile
    (defvar emx/USER_REPO_ROOT (getenv "USER_REPO_ROOT"))
    ;; use-package (why comment the below line out?)
    ;; (add-to-list 'load-path (concat emx/USER_REPO_ROOT "/use-package"))
    (require 'use-package)
    ;; straight
    (defvar bootstrap-version)
    (let ((bootstrap-file
           (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
          (bootstrap-version 6))
      (unless (file-exists-p bootstrap-file)
        (with-current-buffer
            (url-retrieve-synchronously
             "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
             'silent 'inhibit-cookies)
          (goto-char (point-max))
          (eval-print-last-sexp)))
      (load bootstrap-file nil 'nomessage))
    )
  (setq use-package-always-ensure 'nil)
  (unless package--initialized
    (package-initialize t))
  (message (format "(pgm): pkg-mgmt executed ^_-_^!"))
  )

(provide 'pgm)
;;; pgm.el ends here
