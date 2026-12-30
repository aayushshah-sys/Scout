# Runs when a session starts, including after /clear. What it prints goes to Claude.
# It shows the saved status of this folder and of every other copy of the project.
here=$(git rev-parse --show-toplevel 2>/dev/null) || { cat STATUS.local.md 2>/dev/null; exit 0; }
echo "Project status, loaded automatically. Notes can be out of date. Git facts are live."
git worktree list --porcelain | sed -n 's/^worktree //p' | while IFS= read -r dir; do
  [ -d "$dir" ] || continue
  if [ "$dir" = "$here" ]; then echo; echo "## This folder: $dir"
  else echo; echo "## Another copy, possibly in use by another Claude: $dir"; fi
  echo "Branch: $(git -C "$dir" branch --show-current)"
  echo "Last commits:"; git -C "$dir" log -3 --format='- %s (%cr)' 2>/dev/null
  echo "Files not committed:"; git -C "$dir" status --short | head -n 15
  if [ -f "$dir/STATUS.local.md" ]; then
    echo "Notes saved $(date -r "$dir/STATUS.local.md" '+%Y-%m-%d %H:%M'):"
    head -c 2500 "$dir/STATUS.local.md"; echo
  else echo "No notes saved yet."; fi
done
exit 0
