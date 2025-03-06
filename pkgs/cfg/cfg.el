;;; cfg.el --- Configuration -*- lexical-binding: t; -*-

;; Copyright (C) 2024 Bruce Wen

;; Author: Bruce Wen <wenijinew@gmail.com>
;; URL: https://github.com/wenijinew
;; Version: 0.0.1
;; Keywords: Package Manager
;; Package-Requires: ((emacs "28.3"))

;; Commentary:

;;; Code:
(defgroup cfg nil
  "Configuration"
  :group 'emacs)

(defvar emx/REDWOOD_REPO_ROOT (getenv "REDWOOD_REPO_ROOT"))
(defvar emx/USER_REPO_ROOT (getenv "USER_REPO_ROOT"))

;;///////////////////////////////////////////////////////////////////////////////
;; Hooks for programming language modes and other modes
;;///////////////////////////////////////////////////////////////////////////////
(defvar prog-modes "shell-script yaml json java python markdown plantuml elisp/l")
(defvar non-prog-modes "org term eshell treemacs neotree vertico-mod fundamental text")
(defvar JAVA-FILL-COLUMN 120)
(defvar PYTHON-FILL-COLUMN 79)

(defun prog-env-hook()
  "Programming environment features."
  (display-line-numbers-mode t)
  (setq display-line-numbers t)
  (setq display-line-numbers-type 'relative)
  (auto-fill-mode t)
  (display-fill-column-indicator-mode t)
  ;; (highlight-indentation-mode t)
  (setq show-trailing-whitespace t))
(defun non-prog-env-hook()
  "Non-programming environment features."
  (display-line-numbers-mode nil)
  (display-fill-column-indicator-mode nil)
  (setq show-trailing-whitespace nil))

(defun append-suffix (suffix phrases)
  "Append SUFFIX to each of PHRASES."
  (mapcar #'(lambda (phrase) (concat phrase suffix)) phrases))

(defun symbols-from-strings (strings)
  "Given a list of STRINGS, get their symbol values."
  (mapcar #'intern strings))

(defun multiple-mode-add-hook (modes hook)
  "Given a list of x-mode-hook symbols in MODES, add the HOOK to them."
  (mapc (lambda (mode) (add-hook mode hook)) modes))

(defun setup-env (mode-names hook)
  "Setup environment by adding HOOK to MODE-NAMES."
  (let ((modes (symbols-from-strings
                (append-suffix "-mode-hook" (split-string mode-names)))))
    (multiple-mode-add-hook modes hook)))

(defun non-common-hooks()
  "Modes-customization.
Display 'fill column' indicator and dynamically change 'fill-column' value with
different modes."
  (add-hook 'java-mode-hook
            (lambda()
              (progn
                (setq fill-column JAVA-FILL-COLUMN)
                (setq indent-tabs-mode nil)
                )
              ))
  (add-hook 'python-mode (lambda () (setq fill-column PYTHON-FILL-COLUMN)))
  (add-hook 'org-mode (lambda () (setq fill-column -1)))
  (add-hook 'emacs-lisp-mode-hook (lambda() (setq fill-column -1)))
  (add-hook 'plantuml-mode-hook (lambda() (setq fill-column 120)))
  (add-hook 'rust-mode-hook (lambda() (prettify-symbols-mode)))
)

(defun cfg/set-hooks ()
  "Set hooks for kinds of modes."
  (spacemacs-buffer/message "  cfg/set-hooks")
  (setup-env prog-modes 'prog-env-hook)
  (setup-env non-prog-modes 'non-prog-env-hook)
  (non-common-hooks)
  )


(defun cfg/global-switch()
  "Set global switch."
  ;; https://github.com/jorgenschaefer/elpy/issues/1729
  (spacemacs-buffer/message "  cfg/global-switch")
  (set-language-environment "UTF-8")
  (setq load-suffixes '(".so" ".elc" ".el"))
  (turn-on-auto-revert-mode)
  (line-number-mode 1)
  (server-start 'LEAVE-DEAD)
  (xterm-mouse-mode -1)
  (setq-default frame-restore-state-alist '((fullscreen . maximized)))
  (winner-mode)
  (global-tab-line-mode nil)
  ;; (set-face-attribute 'default (selected-frame) :height 200 :family "FiraCode Nerd Font Mono") ;; doesn't work
  (add-to-list 'default-frame-alist
               '(font . "FiraCode Nerd Font Mono-10"))
  (centaur-tabs-headline-match)
  ;; how to make this work? why .bash_aliases doesn't work
  (add-to-list 'auto-mode-alist '("\\(?:.\\(?:\\(?:zsh\\|bash\\|csh\\|vim\\)\\(?:rc\\)?\\)\\|modules\\)\\(?:\\.[^/]+\\)?\\'" . shell-script-mode))
  (setq tab-bar-separator "  "
        tab-bar-new-button-show nil
        tab-bar-close-button-show nil
        tab-bar-button-margin '(5 . 2)
        tab-line-separator "  "
        tab-line-new-button-show nil
        tab-line-close-button-show nil
        tags-file-name "~/.emacs.d/TAGS"
        projectile-tags-file-name "~/.emacs.d/TAGS"
        lsp-java-format-settings-url (concat emx/USER_REPO_ROOT "/dj/jcat-common-code-formatter/src/main/resources/jcat-code-formatter.xml")
        lsp-java-save-actions-organize-imports t
        custom-file (concat emx/REDWOOD_REPO_ROOT "/dotod/src/.emacs.d/custom.el")
        plantuml-jar-path (concat (getenv "HOME") "/.config/plantuml/plantuml-mit-1.2024.7.jar")
        epg-gpg-program "gpg"
        doom-modeline-buffer-file-name-style 'buffer-file-name
        pytest-cmd-flags "--trace-config -x -s -vv"
        centaur-tabs-set-close-button nil
        centaur-tabs-icon-type 'nerd-icons
        centaur-tabs-style "bar"
        centaur-tabs-set-bar 'over
        centaur-tabs-show-new-tab-button nil
        max-lisp-eval-depth 8808
        blacken-line-length 79
        fill-column 79
        auto-save-interval 100
        custom-safe-themes t
        blacken-target-version "py311"
        mode-line-end-spaces nil)
  ;; modify `neo-vc-state-char-alist` after ensuring neotree is loaded (under chatgpt's help)
  (with-eval-after-load 'neotree
    (setq neo-vc-state-char-alist
          (mapcar (lambda (entry)
                    (cons (car entry)
                          (cl-case (car entry)
                            (added (nerd-icons-codicon "nf-cod-add"))
                            (edited (nerd-icons-codicon "nf-cod-edit"))
                            (removed (nerd-icons-codicon "nf-cod-trash"))
                            (conflict (nerd-icons-codicon "nf-cod-diff"))
                            (needs-merge (nerd-icons-codicon "nf-cod-merge"))
                            (missing (nerd-icons-codicon "nf-cod-circle_slash"))
                            (ignored (nerd-icons-codicon "nf-cod-sync_ignored"))
                            (unregistered (nerd-icons-faicon "nf-fa-uniregistry"))
                            (otherwise (cdr entry)))
                          ))
                  neo-vc-state-char-alist)))
  (load custom-file)
  (setq indent-tabs-mode nil)
  (setq-default line-spacing 0.3) ;; doesn't support terminal text mode
  (set-face-attribute 'vertical-border nil :background "default" :foreground "#4e4e7d")
  (set-display-table-slot standard-display-table
                          'vertical-border
                          (make-glyph-code ?│))
  (message (format "(cfg): cfg executed ^-_-^!")))

(defun cfg/set-random-theme ()
  "Randomly choose and apply an Emacs theme."
  (interactive)
  (let* ((themes (custom-available-themes))
         (random-theme (nth (random (length themes)) themes)))
    (mapc #'disable-theme custom-enabled-themes)
    (load-theme random-theme t)
    (message "Loaded theme: %s" random-theme)))

(defun cfg/global-keys()
  "To set global keys. TODO: create prefix command for each group"
  (spacemacs-buffer/message "  cfg/global-keys")
  (global-set-key (kbd "C-c a") 'lsp-execute-code-action)

  ;; use C-c m as prefix for magit
  (global-set-key (kbd "C-c m b") 'magit-blame)
  (global-set-key (kbd "C-c m q") 'magit-blame-quit)

  ;;; C-c C-b bind to beautify-json
  (global-set-key (kbd "C-c C") 'compile)
  (global-set-key (kbd "C-c d") 'kill-line)
  (global-set-key (kbd "C-c g") 'grep-find)
  (global-set-key (kbd "C-c h") 'windmove-left)
  ;; (global-set-key (kbd "C-c H") 'highlight-indentation-mode)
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

  ;;(global-set-key (kbd "C-c t") 'treemacs)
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
  ;; (global-set-key (kbd "C-c l n") 'linum-mode)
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

  ;; cfg
  (define-prefix-command 'cfg)
  (define-key cfg (kbd "c") 'customize)
  (define-key cfg (kbd "b") 'beginning-of-buffer)
  (define-key cfg (kbd "e") 'end-of-buffer)
  (define-key cfg (kbd "f") 'python-fill-paragraph)
  (define-key cfg (kbd "d") 'scroll-other-window-down)
  (define-key cfg (kbd "r") 'revert-buffer)
  (define-key cfg (kbd "t") 'cfg/set-random-theme)
  (define-key cfg (kbd "u") 'scroll-other-window)
  (global-set-key (kbd "C-c c") 'cfg)

  ;; xref
  (add-hook 'xref--xref-buffer-mode-hook
            (lambda ()
              (local-set-key (kbd ",") 'xref-next-line)
              (local-set-key (kbd ".") 'xref-prev-line)))


  ;; references - xref, lsp ref, definitions, implementation etc
  (define-prefix-command 'ref)
  (define-key ref (kbd "d") 'lsp-find-definition)
  (define-key ref (kbd "D") 'lsp-find-declaration)
  (define-key ref (kbd "i") 'lsp-find-implementation)
  (define-key ref (kbd "r") 'xref-find-references)
  (define-key ref (kbd "R") 'lsp-find-references)
  (define-key ref (kbd "s") 'lsp-describe-session)
  (define-key ref (kbd "t") 'lsp-find-type-definition)
  (global-set-key (kbd "M-r") 'ref)

  (global-set-key (kbd "M-n") 'tab-bar-new-tab)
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

  ;; lsp-ui-imenu
  (with-eval-after-load 'lsp-ui-imenu
    (define-key lsp-ui-imenu-mode-map (kbd "o") #'lsp-ui-imenu--view)
    (define-key lsp-ui-imenu-mode-map (kbd "i") #'lsp-ui-imenu--visit))
  )

(defun cfg/set-layout ()
  (spacemacs-buffer/message "  cfg/set-layout")
  (add-to-list 'display-buffer-alist
               `(,(rx bos "*Flycheck errors*" eos)
                 (display-buffer-reuse-window
                  display-buffer-in-side-window)
                 (side            . bottom)
                 (reusable-frames . visible)
                 (window-height   . 0.33)))
  )

(defun test-nerd-icons ()
  ;; test nerd-icon
  (nerd-icons-mdicon "nf-md-information_outline")
  (nerd-icons-octicon "nf-oct-alert")
  )

(provide 'cfg)
;;; cfg.el ends here
