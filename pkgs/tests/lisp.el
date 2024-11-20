;;; package --- Summary
;;; Commentary:
;;; Code:
(require 'centaur-tabs)
(centaur-tabs-line)
(centaur-tabs-hide-tab-cached (current-buffer))
(mapc (lambda (package)
        (message "Package: %s" package))
      package-activated-list)

;;; Function: test-codeium
;;;
;;; test codeium
;;; ---
(defun test-codeium()
  "To test if codeium works.

          (test-codeium))"
  (cl-letf*
    (
        ;; making a new codeium-state (thus a new local language server process)
        ;; takes ~0.2 seconds; avoid when possible
        (state (codeium-state-make :name "chat"))
        ((codeium-config 'codeium/document/text state) "def print_msg('www.google.com'):")
        ((codeium-config 'codeium/document/cursor_offset state) 12)
        ((codeium-config 'codeium-api-enabled state) (lambda (api) (eq api 'GetCompletions))))
    (unwind-protect
        (progn
            (codeium-init state)
            ;; make async requests using codeium-request
            (cdr (codeium-request-synchronously 'GetCompletions state nil)))
        ;; cleans up temp files, kill process. Scheduled async requests on this state will be dropped.
        (codeium-reset state)))
  )

;; test codeium function
(test-codeium)

;; generate autoloads file
(defun extract-sub-directory (dir-name)
  (let ((base-name (file-name-base dir-name)))
    (if (string-match "\\-\\([0-9]+.*\\)$" base-name)
        (substring base-name 0 (match-beginning 0))
      base-name)))

(file-name-base "cape-20241105.8588")
(file-name-base "cape-20241105.858")
(defun ()
    (dolist (sub (split-string "cape-20241105.858" "\\." t))
      (message sub))
  )
(string-match "-\\([0-9]+.*\\)$" "cape-20241105.858")


(substring "cape-20241105.858" 0 (match-beginning 0))
(extract-sub-directory "nerd-icons-corfu-20241101.2309")
(extract-sub-directory "cape-20241105.858")

(package-generate-autoloads "cape" "/repo/egugwen/ws/.spacemacs.d/elpa/30.0/develop/cape-20241105.858")
(package-generate-autoloads "nerd-icons-corfu" "/home/egugwen/.emacs.d/elpa/30.0/develop/nerd-icons-corfu-20241101.2309")
(defun internal--fill-string-single-line (str)
  "Fill string STR to `fill-column'.
This is intended for very simple filling while bootstrapping
Emacs itself, and does not support all the customization options
of fill.el (for example `fill-region')."
  (if (< (length str) fill-column)
      str
    (let* ((limit (min fill-column (length str)))
           (fst (substring str 0 limit))
           (lst (substring str limit)))
      (cond ((string-match "\\( \\)$" fst)
             (setq fst (replace-match "\n" nil nil fst 1)))
            ((string-match "^ \\(.*\\)" lst)
             (setq fst (concat fst "\n"))
             (setq lst (match-string 1 lst)))
            ((string-match ".*\\( \\(.+\\)\\)$" fst)
             (setq lst (concat (match-string 2 fst) lst))
             (setq fst (replace-match "\n" nil nil fst 1))))
      (concat fst (internal--fill-string-single-line lst)))))
(internal--fill-string-single-line ".")



      (message (format ">>> neo-buffer--insert-file-entry vc: %s" vc))
      ;;(if (characterp (car vc)) (insert-char (car vc)) (insert (car vc)))
      (if (characterp (car vc)) (insert-char (car vc)) (propertize (car vc) 'face (cdr vc)))


(provide 'lisp)
;;; lisp.el ends here
