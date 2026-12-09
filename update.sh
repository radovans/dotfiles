#!/usr/bin/env bash
# Pull latest dotfiles and re-apply — safe to run anytime.
# Usage: ./update.sh [--help]
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DOTFILES/scripts/lib.sh"

show_help() {
    echo -e "${BLUE}╔══════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║           Dotfiles Updater                   ║${NC}"
    echo -e "${BLUE}╚══════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${CYAN}USAGE:${NC}"
    echo "  ./update.sh [OPTION]"
    echo ""
    echo -e "${CYAN}OPTIONS:${NC}"
    echo "  -h, --help    Show this help message"
    echo ""
    echo -e "${CYAN}WHAT IT DOES:${NC}"
    echo "  1. Pulls latest changes from git"
    echo "  2. Re-applies shell config symlinks"
    echo "  3. Updates Oh My Zsh"
    echo "  4. Re-applies git config symlinks"
    echo "  5. Updates Claude marketplace skills"
    echo "  6. Re-applies Claude settings symlink"
    echo "  7. Re-applies Cursor settings symlinks"
    echo "  8. Re-applies IntelliJ IDEA settings"
    echo "  9. Runs brew bundle + upgrade + cleanup (incl. JDKs)"
    echo " 10. Ensures Node matches NODE_VERSION in config.sh"
    echo " 11. Verifies Java matches JAVA_VERSION in config.sh"
    echo ""
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" || "${1:-}" == "help" ]]; then
    show_help
    exit 0
fi

echo -e "${BLUE}╔══════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║           Dotfiles Updater                   ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════╝${NC}"
echo ""

# Pull latest changes
info "Pulling latest dotfiles..."
git -C "$DOTFILES" pull --rebase
success "Dotfiles up to date"
echo ""

# Re-apply symlinks
echo -e "${CYAN}━━━ Shell config ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/shell.sh"
echo ""

echo -e "${CYAN}━━━ Oh My Zsh ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/ohmyzsh.sh"
echo ""

echo -e "${CYAN}━━━ Git config ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/git.sh"
echo ""

echo -e "${CYAN}━━━ Claude marketplace ━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/marketplace.sh"
echo ""

echo -e "${CYAN}━━━ Claude settings ━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/claude.sh"
echo ""

echo -e "${CYAN}━━━ Cursor ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/cursor.sh"
echo ""

echo -e "${CYAN}━━━ IntelliJ IDEA ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/idea.sh"
echo ""

# Homebrew first — installs nvm, Temurin JDKs, and the rest of the Brewfile
echo -e "${CYAN}━━━ Homebrew ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
info "Updating Homebrew..."
brew update --quiet
brew bundle --file="$DOTFILES/macos/Brewfile"
brew upgrade
brew cleanup
success "Homebrew up to date"
echo ""

# Node via nvm (NODE_VERSION from config.sh) — needs nvm from Brewfile
echo -e "${CYAN}━━━ Node ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$DOTFILES/scripts/node.sh"
echo ""

# Confirm configured Java LTS is on the machine (installed via Brewfile)
echo -e "${CYAN}━━━ Java ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
if JAVA_HOME_PATH="$(/usr/libexec/java_home -v "$JAVA_VERSION" 2>/dev/null)"; then
    success "Java $JAVA_VERSION available at $JAVA_HOME_PATH"
else
    warn "Java $JAVA_VERSION not found — check Brewfile has temurin@$JAVA_VERSION"
fi
echo ""

echo -e "${GREEN}╔══════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║       Update complete! Reload your shell.    ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════╝${NC}"
