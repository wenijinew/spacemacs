;; show all nerd icons
(setq count 0)
(message nerd-icons-font-family)
(dolist (icon nerd-icons/mdicon-alist)
  (setq count (1+ count))
  (setq icon-name (elt icon 0))
  (setq icon-symbol (nerd-icons-mdicon icon-name))
  (message (format "%d %s: %s" count icon-name icon-symbol)))

(insert (nerd-icons-mdicon "nf-md-advertisements"))
(insert (nerd-icons-codicon "nf-cod-save"))
(message (format "Show unicode char %s and %s" "\u2502" "\u9474"))


(nerd-icons-codicon "nf-cod-add")
(nerd-icons-insert-codicon "nf-cod-add"#("" 0 1 (face (:family "Symbols Nerd Font Mono" :height 1.0) font-lock-face (:family "Symbols Nerd Font Mono" :height 1.0) display (raise 0.0) rear-nonsticky t)))
