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
    neotree
    compat-30
    compat-29
    compat-28
    compat
    nerd-icons
    centaur-tabs
    doom-themes
    (cfg :location local)
    ))

(defun cfg/init-neotree ()
  (use-package neotree
    :defer t)
  )

(defun cfg/init-nerd-icons ()
  (use-package nerd-icons
    :defer t)
  )

(defun cfg/init-centaur-tabs ()
  (use-package centaur-tabs
    :defer t
    :init
    (setq centaur-tabs-set-icons t)
    :config
    (centaur-tabs-mode 1)))

(defun cfg/init-cfg ()
  "Init cfg."
  (spacemacs-buffer/message "  cfg/init-cfg")
  (require 'cfg)
  (use-package nerd-icons
    :defer t)
  (cfg/global-keys)
  (cfg/global-switch)
  (cfg/set-hooks)
  (cfg/set-layout))

(defun cfg/init-compat-30 ()
  "Init compat-30."
  (use-package compat-30
    :defer t)
  )

(defun cfg/init-compat-29 ()
  "Init compat-29."
  (use-package compat-29
    :defer t)
  )

(defun cfg/init-compat-28 ()
  "Init compat-28."
  (use-package compat-28
    :defer t)
  )

(defun cfg/init-compat ()
  "Init compat."
  (use-package compat
    :defer t)
  )

(defun cfg/init-multiple-cursors()
  "Init multiple-cursors."
  (use-package multiple-cursors
    :defer t)
  )

(defun cfg/init-doom-themes ()
  "Init doom-themes."
  (use-package doom-themes
    :straight (:host github :repo "doomemacs/themes")))

;;; packages.el ends here
