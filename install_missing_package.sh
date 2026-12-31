#!/usr/bin/env bash

# call zed to start emacs in nw mode, the log is written to $WS_ROOT/.sockets/E.X.9066.err.log
# if any package is missed, zed will fail, and the log will have one line like 
# "Debugger entered--Lisp error: (file-missing "Cannot open load file" "No such file or directory" "volatile-highlights")
# to tell the missed package
# install the missed package and rerun zed to repeat the process until there is no missed package anymore

epkg-install() {
  if [[ -z "$1" ]]; then
    echo "usage: epkg-install <package-name>" >&2
    return 1
  fi

  EPKG="$1" emacs -Q --batch --eval '(progn
    (require (quote package))
    (setq package-user-dir
          (expand-file-name (format "~/.emacs.d/elpa/%s/develop" emacs-version)))
    (add-to-list (quote package-archives)
                 (quote ("melpa" . "https://melpa.org/packages/")))
    (package-initialize)
    (package-refresh-contents)
    (package-install (intern (getenv "EPKG"))))'
}

epkg_heal() {
  local log="${EPKG_LOG:-$WS_ROOT/.sockets/E.X.9066.err.log}"
  local tried="${1:- }"
  local pkg

  rm -f "$log"
  EPKG_LOG="$log" zed       # quit Emacs (C-x C-c) to continue

  if [[ ! -f "$log" ]]; then
    echo "epkg_heal: $log was not written" >&2
    return 1
  fi

  pkg=$(sed -nE 's/.*file-missing "Cannot open load file" "[^"]*" "([^"]+)".*/\1/p' "$log" | head -n 1)

  if [[ -z "$pkg" ]]; then
    echo "epkg_heal: no missing package found in $log"
    return 0
  fi

  if [[ "$tried" == *" $pkg "* ]]; then
    echo "epkg_heal: '$pkg' is still missing after install, stopping" >&2
    return 1
  fi

  echo "epkg_heal: installing $pkg"
  epkg-install "$pkg" || return 1

  epkg_heal "$tried$pkg "
}

epkg_heal
