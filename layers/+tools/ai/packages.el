;;; package --- Summary
;;; Commentary:
;;; Code:
(defconst ai-packages
  '(ai
    ))

(defun ai/init-ai()
  (require 'compat-28)
  (require 'cape)
  (use-package codeium
    :straight (:host github :repo "Exafunction/codeium.el")
    :init
    ;; enterprise authentication
    (setq-default codeium-enterprise t)
    (setq-default codeium-portal-url
                  "https://codingbuddy.onprem.gic.ericsson.se")
    (setq-default codeium-api-url
                  "https://codingbuddy.onprem.gic.ericsson.se/_route/api_server")
    (setq codeium/metadata/api_key "e97af9f9-2495-4097-8815-1f563f80e173")

    ;; use globally
    (add-to-list 'completion-at-point-functions #'codeium-completion-at-point)

    ;; start when emacs start
    (add-hook 'emacs-startup-hook
              (lambda () (run-with-timer 0.1 nil #'codeium-init)))

    :config
    (setq use-dialog-box nil)
    ;; get codeium status in the modeline
    (setq codeium-mode-line-enable
          (lambda (api) (not (memq api '(CancelRequest Heartbeat AcceptCompletion)))))
    (add-to-list 'mode-line-format '(:eval (car-safe codeium-mode-line)) t)

    ;; for java-mode
    ;; (add-hook 'java-mode-hook
    ;;    (lambda ()
    ;;        (setq-local completion-at-point-functions
    ;;            (list (cape-super-capf #'codeium-completion-at-point #'lsp-completion-at-point)))))

    ;; use M-x codeium-diagnose to see apis/fields that would be sent to the local language server
    (setq codeium-api-enabled
          (lambda (api)
            (memq api '(GetCompletions Heartbeat CancelRequest GetAuthToken RegisterUser auth-redirect AcceptCompletion))))
  ))

(provide 'packages)

;;; packages.el ends here
