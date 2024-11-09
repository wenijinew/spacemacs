;;; packages.el --- cfg - Configuration
;;
;; Copyright (c) 2024 Bruce Wen
;;
;; Author: Bruce Wen <wenijinew@gmail.com>
;; URL: https://github.com/wenijinew
;; Version: 0.0.1
;; Keywords: Configuration
;; Package-Requires: ((emacs "28.3"))

;;; Commentary:

;;; Code:

(defconst cfg-packages
  '(
    (pgm :location local)
    compat-30
    compat-29
    compat-28
    compat
    (cfg :location local)
    ))

(defun cfg/init-pgm ()
  (require 'pgm)
  (pgm/pkg-mgmt))

(defun pgm/pkg-mgmt()
  "Package management function."
  (require 'package)
  (setq package-archives '(("melpa" . "https://melpa.org/packages/")
                           ("org" . "https://orgmode.org/elpa/")
                           ("elpa" . "https://elpa.gnu.org/packages/")))
  (eval-when-compile
    (defvar emx/USER_REPO_ROOT (getenv "USER_REPO_ROOT"))
    ;; use-package
    (add-to-list 'load-path (concat emx/USER_REPO_ROOT "/use-package"))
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
(pgm/pkg-mgmt)
(defun cfg/init-cfg ()
  (require 'cfg)
  (require 'doom-themes)
  (cfg/global-keys)
  (cfg/global-switch)
  (cfg/set-hooks)
  (cfg/set-layout))

(defun cfg/init-compat-30 ()
  (require 'compat-30))

(defun cfg/init-compat-29 ()
  (require 'compat-29))

(defun cfg/init-compat-28 ()
  (require 'compat-28))

(defun cfg/init-compat ()
  (require 'compat))
