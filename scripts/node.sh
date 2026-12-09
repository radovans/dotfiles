#!/usr/bin/env bash
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DOTFILES/scripts/lib.sh"
export NVM_DIR="$HOME/.nvm"
mkdir -p "$NVM_DIR"

NVM_PREFIX="$(brew --prefix nvm 2>/dev/null || true)"
if [ -n "$NVM_PREFIX" ] && [ -s "$NVM_PREFIX/nvm.sh" ]; then
    # shellcheck source=/dev/null
    source "$NVM_PREFIX/nvm.sh"
    info "Installing Node $NODE_VERSION (from config.sh)..."
    nvm install "$NODE_VERSION"
    nvm use "$NODE_VERSION"
    nvm alias default "$NODE_VERSION"
    success "Node $(node --version) active, set as default"
else
    warn "nvm not found — run ./install.sh --step homebrew first"
fi
