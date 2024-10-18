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
    (cfg :location local)
    ))


(defun cfg/init-cfg ()
  (require 'cfg)
  (cfg/global-keys)
  (cfg/global-switch)
  (cfg/set-hooks))
