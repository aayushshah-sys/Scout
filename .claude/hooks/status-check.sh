# Runs each time Claude finishes a reply. If project files changed after the
# status notes were last saved, it asks Claude to update them, once.
case "$(cat | tr -d ' \n')" in *'"stop_hook_active":true'*) exit 0;; esac
cd "$(git rev-parse --show-toplevel 2>/dev/null)" 2>/dev/null || exit 0
stale=$({ git diff --name-only HEAD; git ls-files -o --exclude-standard; git diff --name-only main...HEAD; } 2>/dev/null |
  while IFS= read -r file; do
    [ -e "$file" ] || continue
    if [ ! -f STATUS.local.md ] || [ "$file" -nt STATUS.local.md ]; then echo yes; break; fi
  done)
[ -n "$stale" ] && echo '{"hookSpecificOutput":{"hookEventName":"Stop","additionalContext":"Project files changed since STATUS.local.md was last saved. Update it as CLAUDE.md describes, then finish without repeating your last message."}}'
exit 0
