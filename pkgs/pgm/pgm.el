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
(defvar emx/REDWOOD_REPO_ROOT (getenv "REDWOOD_REPO_ROOT"))

(defun pkg-mgmt()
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
  (message (format "(pmg): pkg-mgmt executed ^_-_^!"))
  )

(defun set-global-keys()
  "To set global keys. TODO: create prefix command for each group"
  (global-set-key (kbd "C-c a") 'lsp-execute-code-action)

  ;; use C-c b as prefix for buffer
  (global-set-key (kbd "C-c b r") 'revert-buffer)
  (global-set-key (kbd "C-c b b") 'beginning-of-buffer)
  (global-set-key (kbd "C-c b e") 'end-of-buffer)

  ;; use C-c m as prefix for magit
  (global-set-key (kbd "C-c m b") 'magit-blame)
  (global-set-key (kbd "C-c m q") 'magit-blame-quit)

  ;;; C-c C-b bind to beautify-json
  (global-set-key (kbd "C-c c") 'customize)
  (global-set-key (kbd "C-c C") 'compile)
  (global-set-key (kbd "C-c d") 'kill-line)
  (global-set-key (kbd "C-c g") 'grep-find)
  (global-set-key (kbd "C-c h") 'windmove-left)
  (global-set-key (kbd "C-c H") 'highlight-indentation-mode)
  (global-set-key (kbd "C-c j") 'windmove-right)
  (global-set-key (kbd "C-c r") 'tab-bar-close-tab)
  (global-set-key (kbd "C-c n") 'neotree-toggle)
  (global-set-key (kbd "M-v") 'scroll-down)

  ;; faces
  (global-set-key (kbd "C-c f l") 'list-faces-display)

  ;; evil
  (global-set-key (kbd "C-c e e") 'turn-on-evil-mode)
  (global-set-key (kbd "C-c e d") 'turn-off-evil-mode)

  ;; macro - r: record, R: stop record or run recorded macro
  (global-set-key (kbd "C-c m s") 'kmacro-start-macro-or-insert-counter)
  (global-set-key (kbd "C-c m d") 'kmacro-end-or-call-macro)
  (global-set-key (kbd "C-c m c") 'kmacro-call-macro)
  (global-set-key (kbd "C-c m l") 'kmacro-name-last-macro)

  ;; use C-c l as prefix for lsp commands
  (global-set-key (kbd "C-c l r") 'lsp-rename)
  (global-set-key (kbd "C-c l u") 'upcase)
  (global-set-key (kbd "C-c l d") 'downcase-dwim)
  (global-set-key (kbd "C-c l s") 'lsp-describe-session)
  (global-set-key (kbd "C-c l e") 'lsp-treemacs-errors-list)
  (global-set-key (kbd "C-c l E") 'flycheck-list-errors)
  (global-set-key (kbd "C-c l f") 'lsp-format-buffer)
  (global-set-key (kbd "C-c l F") 'lsp-java-organize-imports)
  (global-set-key (kbd "C-c l R") 'lsp-find-references)

  ;; use C-c s as prefix for smerge commands
  (global-set-key (kbd "C-c s p") 'smerge-prev)
  (global-set-key (kbd "C-c s n") 'smerge-next)
  (global-set-key (kbd "C-c s k h") 'smerge-keep-upper)
  (global-set-key (kbd "C-c s k l") 'smerge-keep-lower)
  (global-set-key (kbd "C-c s k a") 'smerge-keep-all)

  (global-set-key (kbd "C-c t") 'treemacs)
  (global-set-key (kbd "C-c u") 'untabify)
  (global-set-key (kbd "C-c k") 'kill-whole-line)
  (global-set-key (kbd "C-c v") 'vc-annotate)
  (global-set-key (kbd "C-c w") 'whitespace-cleanup)
  (global-set-key (kbd "C-c x") 'whitespace-mode)
  (global-set-key (kbd "C-c z") 'undo-redo)
  (global-set-key (kbd "C-c (") 'indent-region)
  (global-set-key (kbd "C-c =") 'maximize-window)
  (global-set-key (kbd "C-c .") 'xref-find-references)
  (global-set-key (kbd "C-c <up>") 'windmove-up)
  (global-set-key (kbd "C-c <down>") 'windmove-down)
  (global-set-key (kbd "C-c l n") 'linum-mode)
  (global-set-key (kbd "C-c l N") 'display-line-numbers-mode)
  ;; anzu-query-replace
  (define-prefix-command 'anzu-keys)
  (define-key anzu-keys (kbd "a") 'anzu-query-replace)
  (define-key anzu-keys (kbd "s") 'anzu-query-replace-regexp)
  (define-key anzu-keys (kbd "d") 'anzu-query-replace-at-cursor)
  (define-key anzu-keys (kbd "f") 'anzu-query-replace-at-cursor-thing)
  (define-key anzu-keys (kbd "g") 'anzu-isearch-query-replace)
  (define-key anzu-keys (kbd "h") 'anzu-isearch-query-replace-regexp)
  (global-set-key (kbd "M-s r") 'anzu-keys)

  ;; scroll
  (define-prefix-command 'scroll-keys)
  (define-key scroll-keys (kbd "d") 'scroll-other-window-down)
  (define-key scroll-keys (kbd "u") 'scroll-other-window)
  (global-set-key (kbd "M-s s") 'scroll-keys)


  (global-set-key (kbd "M-r") 'repeat)
  (global-set-key (kbd "M-n") 'tab-bar-new-tab)
  (global-set-key (kbd "M-m") 'tab-bar-switch-to-prev-tab)
  (global-set-key (kbd "M-o") 'lsp-ui-imenu)
  (global-set-key (kbd "M-<up>") 'tab-previous)
  (global-set-key (kbd "M-<down>") 'tab-next)
  (global-set-key (kbd "<escape>") 'keyboard-escape-quit)
  ;; rebind global keys to emacs extensions keys
  ;; (global-set-key (kbd "M-x") 'helm-M-x)
  (global-set-key (kbd "C-x c C-b") 'helm-mini)

  ;; multiple-cursors
  (global-set-key (kbd "C-c m e") 'mc/edit-lines)
  (global-set-key (kbd "C-c m n") 'mc/mark-next-like-this)
  (global-set-key (kbd "C-c m p") 'mc/mark-previous-like-this)
  (global-set-key (kbd "C-c m a") 'mc/mark-all-like-this)
  (global-set-key (kbd "C-c m r") 'mc/mark-all-in-region-regexp)
  )

(defun global-switch()
  "Set global switch."
  ;; https://github.com/jorgenschaefer/elpy/issues/1729
  (set-language-environment "UTF-8")
  (turn-on-auto-revert-mode)
  (line-number-mode 1)
  (server-start)
  (setq-default frame-restore-state-alist '((fullscreen . maximized)))
  (winner-mode)
  ;; (global-tab-line-mode t)
  (set-face-attribute 'default (selected-frame) :height 200)
  ;; how to make this work? why .bash_aliases doesn't work
  (add-to-list 'auto-mode-alist '("\\(?:.\\(?:\\(?:zsh\\|bash\\|csh\\|vim\\)\\(?:rc\\)?\\)\\|modules\\)\\(?:\\.[^/]+\\)?\\'" . shell-script-mode))
  (setq tab-bar-separator "  "
        tab-line-separator "  "
        tab-bar-button-margin '(5 . 2)
        tags-file-name "~/.emacs.d/TAGS"
        custom-file (concat emx/REDWOOD_REPO_ROOT "/dotod/src/.emacs.d/custom.el")
        mode-line-end-spaces nil)
  (load custom-file)
  (setq indent-tabs-mode nil)
  (set-display-table-slot standard-display-table
                          'vertical-border
                          (make-glyph-code ?│)))

(provide 'pgm)
;;; pgm.el ends here
