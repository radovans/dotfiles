#!/usr/bin/env bash
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DOTFILES/scripts/lib.sh"

info "Setting up java-lint..."
bash "$DOTFILES/java/bin/java-lint-setup"
