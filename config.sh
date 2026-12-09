#!/usr/bin/env bash
# Central configuration for dotfiles.
# Edit this file — scripts pick up values from here automatically.

# ── Machine ───────────────────────────────────────────────────────────────────
COMPUTER_NAME="radovan-mac"

# ── Shell ─────────────────────────────────────────────────────────────────────
ZSH_THEME="robbyrussell"

# ── Java ──────────────────────────────────────────────────────────────────────
# Run /usr/libexec/java_home -V to list installed versions
# Current LTS: 25 (Temurin). Non-LTS releases (e.g. 27) are not used as default.
JAVA_VERSION="25"

# ── Node ──────────────────────────────────────────────────────────────────────
# Current LTS — bump when a new even-numbered LTS ships (nodejs.org)
NODE_VERSION="v26.15.0"

# ── Claude marketplace ────────────────────────────────────────────────────────
MARKETPLACE_REPO="https://github.com/radovans/claude-marketplace"
