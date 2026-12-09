#!/usr/bin/env bash
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DOTFILES/scripts/lib.sh"

# JDKs themselves come from Brewfile (temurin@…). This step only verifies
# the active LTS from config.sh is present, then sets up java-lint.
info "Checking Java $JAVA_VERSION (JAVA_VERSION from config.sh)..."
if JAVA_HOME_PATH="$(/usr/libexec/java_home -v "$JAVA_VERSION" 2>/dev/null)"; then
    success "Java $JAVA_VERSION at $JAVA_HOME_PATH"
else
    warn "Java $JAVA_VERSION not found — install JDKs via ./install.sh --step homebrew"
fi

info "Setting up java-lint..."
bash "$DOTFILES/java/bin/java-lint-setup"
