#!/bin/bash
# Symlink every script in dotfiles/bin into ~/.local/bin and add shell aliases.
# Safe to run more than once.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
ZSHRC="$HOME/.zshrc"

mkdir -p "$BIN_DIR"

for script in "$DOTFILES_DIR"/bin/*; do
  name="$(basename "$script")"
  target="$BIN_DIR/$name"
  chmod +x "$script"
  if [[ -L "$target" && "$(readlink "$target")" == "$script" ]]; then
    echo "✅ $name already linked"
  elif [[ -e "$target" ]]; then
    echo "⚠️  $target exists and is not a symlink to this repo, skipping"
  else
    ln -s "$script" "$target"
    echo "🔗 $name -> $target"
  fi
done

# Aliases: one per line, appended to ~/.zshrc if missing.
ALIASES=(
  'alias ss="simulator-screenshot"'
)

touch "$ZSHRC"
for alias_line in "${ALIASES[@]}"; do
  if grep -qxF "$alias_line" "$ZSHRC"; then
    echo "✅ alias present: $alias_line"
  else
    printf '\n%s\n' "$alias_line" >> "$ZSHRC"
    echo "➕ added to ~/.zshrc: $alias_line"
  fi
done

if ! grep -q "$BIN_DIR" <<< "$PATH"; then
  echo "⚠️  $BIN_DIR is not on your PATH. Add this to ~/.zshrc:"
  echo '   export PATH="$HOME/.local/bin:$PATH"'
fi

echo "Done. Run 'source ~/.zshrc' or open a new terminal."
