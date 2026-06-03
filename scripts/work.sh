#!/usr/bin/env bash
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DOTFILES/scripts/lib.sh"

WORK_DIR="$DOTFILES/work"
LOCAL_BIN="$HOME/.local/bin"

mkdir -p "$LOCAL_BIN"

info "Symlinking work scripts to ~/.local/bin..."

shopt -s nullglob
scripts=("$WORK_DIR"/*)
shopt -u nullglob

if [ "${#scripts[@]}" -eq 0 ]; then
    info "No work scripts found yet — add scripts to $WORK_DIR"
    exit 0
fi

for script in "${scripts[@]}"; do
    name="$(basename "$script")"
    chmod +x "$script"
    symlink "$script" "$LOCAL_BIN/$name"
done
