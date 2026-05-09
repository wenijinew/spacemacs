# Spacemacs Keybinding Cheat Sheet

Leader: `,` | Emacs leader: `M-m` | Major mode leader: disabled

## Navigation & Windows

| Key | Action |
|-----|--------|
| `C-c h` | Window left |
| `C-c j` | Window right |
| `C-c <up>` | Window up |
| `C-c <down>` | Window down |
| `C-c =` | Maximize window |
| `M-n` | New tab |
| `M-<up>` | Previous tab |
| `M-<down>` | Next tab |
| `C-c r` | Close tab |
| `C-c n` | Neotree toggle |
| `M-o` | LSP UI imenu |
| `, oc` | Delete other windows |

## LSP & Code Intelligence (`C-c l` prefix)

| Key | Action |
|-----|--------|
| `C-c l d` | Find definition |
| `C-c l D` | Find declaration |
| `C-c l i` | Find implementation |
| `C-c l t` | Find type definition |
| `C-c l R` | Find references (LSP) |
| `C-c l F` | Find references (xref) |
| `C-c l r` | Rename symbol |
| `C-c l f` | Format buffer |
| `C-c l o` | Organize imports (Java) |
| `C-c l s` | Describe session |
| `C-c l e` | Treemacs errors |
| `C-c l E` | Flycheck errors |
| `C-c a` | LSP code action |
| `C-c .` | xref find references |

## Git / Magit (`C-c m` prefix for magit)

| Key | Action |
|-----|--------|
| `C-c m b` | Magit blame |
| `C-c m q` | Magit blame quit |
| `C-c c a` | Commit amend |
| `C-c v` | VC annotate |

## Editing

| Key | Action |
|-----|--------|
| `C-c d` | Kill line |
| `C-c k` | Kill whole line |
| `C-c u` | Untabify |
| `C-c w` | Whitespace cleanup |
| `C-c x` | Whitespace mode |
| `C-c z` | Undo-redo |
| `C-c (` | Indent region |
| `M-v` | Scroll down |

## Multiple Cursors (`C-c m` prefix)

| Key | Action |
|-----|--------|
| `C-c m e` | Edit lines |
| `C-c m n` | Mark next like this |
| `C-c m p` | Mark previous like this |
| `C-c m a` | Mark all like this |
| `C-c m r` | Mark all in region (regexp) |

## Macros (`C-c m` prefix)

| Key | Action |
|-----|--------|
| `C-c m s` | Start macro |
| `C-c m d` | End/call macro |
| `C-c m c` | Call macro |
| `C-c m l` | Name last macro |

## Search & Replace (`M-s r` prefix)

| Key | Action |
|-----|--------|
| `M-s r a` | Query replace |
| `M-s r s` | Query replace regexp |
| `M-s r d` | Replace at cursor |
| `M-s r f` | Replace at cursor thing |
| `M-s r g` | Isearch query replace |
| `M-s r h` | Isearch query replace regexp |
| `C-c g` | Grep find |

## Smerge / Merge Conflicts (`C-c s` prefix)

| Key | Action |
|-----|--------|
| `C-c s p` | Previous conflict |
| `C-c s n` | Next conflict |
| `C-c s k h` | Keep upper (HEAD) |
| `C-c s k l` | Keep lower |
| `C-c s k a` | Keep all |

## Cfg Commands (`C-c c` prefix)

| Key | Action |
|-----|--------|
| `C-c c b` | Beginning of buffer |
| `C-c c e` | End of buffer |
| `C-c c f` | Python fill paragraph |
| `C-c c r` | Revert buffer |
| `C-c c t` | Random theme |
| `C-c c T` | Toggle tab mode |
| `C-c c u` | Scroll other window |
| `C-c c c` | Customize |
| `M-r` | Random theme (shortcut) |

## Leader (`,`) Shortcuts

| Key | Action |
|-----|--------|
| `, pw` | Pyvenv workon |
| `, fw` | Save buffer |
| `, fa` | List buffers |
| `, ca` | Calculator |

## Evil / Mode Toggle

| Key | Action |
|-----|--------|
| `C-c e e` | Turn on evil mode |
| `C-c e d` | Turn off evil mode |
| `<escape>` | Keyboard escape quit |

## Compile & Tools

| Key | Action |
|-----|--------|
| `C-c C` | Compile |
| `C-c l N` | Toggle line numbers |
| `C-c f l` | List faces |
