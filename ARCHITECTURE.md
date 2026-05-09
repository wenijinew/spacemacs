# Spacemacs Architecture Notes

## Layer Load Order

Layers load in the order listed in `dotspacemacs-configuration-layers`:

```
1. pgm          — Package management (straight.el + use-package bootstrap)
2. auto-completion — Company with tooltip alignment
3. ibuffer      — Buffer management
4. git          — Magit + git integration
5. lsp          — Language Server Protocol core
6. java         — Java LSP (eclipse.jdt.ls)
7. scala        — Scala (metals)
8. go           — Go LSP
9. csv/toml/json/lua — Simple file modes
10. plantuml    — Diagram rendering
11. python      — Pyright LSP + black formatter
12. markdown    — Markdown editing
13. yaml        — YAML with LSP
14. version-control — VC layer
15. neotree     — File tree sidebar
16. tabs        — Centaur tabs
17. elfeed      — RSS reader
18. cfg         — Custom config (keybindings, hooks, layout) — LAST
```

**Key insight**: `pgm` loads FIRST to bootstrap straight.el before any other layer needs packages. `cfg` loads LAST so it can override/configure everything set up by prior layers.

## Excluded Packages — Rationale

| Package | Reason |
|---------|--------|
| `term-cursor` | Interferes with terminal cursor rendering |
| `yasnippet-snippets`, `helm-c-yasnippet`, `auto-yasnippet` | Snippets not used in workflow |
| `evil-unimpaired` | Conflicts with custom keybindings |
| `wgrep`, `orderless`, `embark*`, `consult*`, `compleseus-spacemacs-help` | Compleseus completion framework not used (using helm/default) |
| `smex` | Replaced by other M-x enhancement |
| `code-cells` | Depends on `defvar-keymap` from compat-29, breaks Emacs 28.3 |
| `code-review`, `forge` | Broken: emacsql-sqlite/info errors |
| `flyspell` | Spell checking not needed in dev workflow |
| `importmagic`, `epc` | Very old, unmaintained Python packages |
| `indent-guide`, `highlight-indent-guides` | Old/ugly/unmaintained indentation display |
| `lsp-treemacs` | Broken: "Invalid image type 'gif'" in Emacs 29.4 |
| `hl-todo` | Depends on compat-29 `defvar-keymap`, breaks Emacs 28.3 |
| `org-mode` | "Bytecode stack overflow" in Emacs 29.4 build |
| `dap-mode` | Debug adapter not used |
| `helm-pydoc`, `cython-mode`, `eldoc` | Unused Python tooling |
| `ggtags`, `helm-cscope`, `xcscope` | Tags-based navigation replaced by LSP |
| `semantic`, `sphinx-doc` | Replaced by LSP |
| `anaconda-mode`, `company-anaconda` | Replaced by pyright LSP |
| `browse-at-remote`, `drag-stuff`, `hide-comnt`, `lorem-ipsum`, `multi-line`, `paradox`, `pip-requirements`, `writeroom-mode` | Unused utilities |
| `tree-sitter` | Not needed with LSP providing syntax features |
| `window-purpose` | Conflicts with custom window management |
| `nose`, `live-py-mode` | Unused Python test/live runners |

## Custom Package Sources

- **straight.el**: Bootstrapped in `pgm` layer for packages not in MELPA
- **doom-themes**: Pulled from GitHub via straight (`doomemacs/themes`)
- **Local packages**: `pgm.el` and `cfg.el` in `pkgs/` dir, symlinked into layer `local/` dirs

## Key Design Decisions

1. **`spacemacs-sync-packages 'nil`** — Prevents Spacemacs from auto-removing packages not in layer list
2. **Hybrid editing** — Vim motions + Emacs insert state for best of both worlds
3. **Leader `,`** — Frees SPC for other uses, comma is faster to reach
4. **Relative line numbers** — For efficient vim-style `5j`/`3k` jumps
5. **Auto-resume layouts** — Restores workspace state between sessions
6. **Server mode** — Enables `emacsclient` for fast file opening from terminal
7. **FiraCode Nerd Font** — Ligatures + icon support (nerd-icons for neotree/tabs)
