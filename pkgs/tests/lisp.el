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
        (state (codeium-state-make :name "example"))
        ((codeium-config 'codeium/document/text state) "def fibi(n):")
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

(test-codeium)

(provide 'lisp)
;;; lisp.el ends here
