;;; packages.el --- -*- lexical-binding: nil; -*-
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
    ;; compat-31
    ;; comment below ones to avoid the error: invalid-function static-when
    ;; https://github.com/magit/magit/issues/5568
    ;; compat-30
    ;; compat-29
    ;; compat-28
    compat
    multiple-cursors
    (cfg :location local)
    doom-themes
    ))

(defun cfg/init-cfg ()
  "Init cfg."
  (spacemacs-buffer/message "  cfg/init-cfg")
  ;;; must create symlink for cfg, otherwise, it won't work (the same for other customized layers
  ;;; cd .spacemacs.d/layers/+cfg/cfg; mkdir local; cd local; ln -s .spacemacs.d/pkgs/cfg/ cfg
  ;;; if you don't want to create symlink, then you have to copy the package
  ;;; folder under local since we configured :location as local - see defconst cfg-packages above
  (require 'cfg)
  (require 'nerd-icons)
  (require 'undo-fu)
  (require 'diff-hl-margin)
  (require 'diff-hl)
  (require 'lsp-pyright)
  (require 'helm-buffers)
  (require 'magit-status)
  (require 'helm-files)
  (cfg/global-keys)
  (cfg/global-switch)
  (cfg/set-hooks)
  (cfg/set-layout))

(defun cfg/init-compat-31 ()
  "Init compat-31."
  (require 'compat-31))

(defun cfg/init-compat-30 ()
  "Init compat-30."
  (require 'compat-30))

(defun cfg/init-compat-29 ()
  "Init compat-29."
  (require 'compat-29))

(defun cfg/init-compat-28 ()
  "Init compat-28."
  (require 'compat-28))

(defun cfg/init-compat ()
  "Init compat."
  (require 'compat))

(defun cfg/init-multiple-cursors()
  "Init multiple-cursors."
  (require 'multiple-cursors))

(defun cfg/init-doom-themes ()
  "Init doom-themes."
  (use-package doom-themes
    :straight (:host github :repo "doomemacs/themes")))

;;; packages.el ends here
