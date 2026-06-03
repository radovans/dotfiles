# ── Navigation ────────────────────────────────────────────────────────────────
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."
alias ~="cd ~"
alias -- -="cd -"

alias l="ls"
alias ll="ls -al"
alias o="open ."
alias home="cd ~"

alias dl="cd ~/Downloads"
alias dt="cd ~/Desktop"

# ── Directories ───────────────────────────────────────────────────────────────
alias dotfiles="cd $DOTFILES"
alias dotfiles-update="bash $DOTFILES/update.sh"
alias library="cd $HOME/Library"
alias dev="cd $HOME/Developer"

# ── Git ───────────────────────────────────────────────────────────────────────
alias gst="git status"
alias gpl="git pull"
alias gcp="git cherry-pick -x"

# ── Apps ──────────────────────────────────────────────────────────────────────
alias chrome='/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome'

# ── Shortcuts ─────────────────────────────────────────────────────────────────
# Recursively delete `.DS_Store` files
alias cleanup="find . -type f -name '*.DS_Store' -ls -delete"

# Empty the Trash on all mounted volumes and the main HDD.
# Also, clear Apple’s System Logs to improve shell startup speed.
# Finally, clear download history from quarantine. https://mths.be/bum
alias emptytrash="sudo rm -rfv /Volumes/*/.Trashes; sudo rm -rfv ~/.Trash; sudo rm -rfv /private/var/log/asl/*.asl; sqlite3 ~/Library/Preferences/com.apple.LaunchServices.QuarantineEventsV* 'delete from LSQuarantineEvent'"

# Print each PATH entry on a separate line
alias path='echo -e ${PATH//:/\\n}'

# ── Scripts ───────────────────────────────────────────────────────────────────
scripts() {
  local bin="$HOME/.local/bin"
  local name desc
  printf "\nScripts in ~/.local/bin:\n\n"
  for f in "$bin"/*; do
    [[ -f "$f" && -x "$f" ]] || continue
    head -1 "$f" | grep -q '^#!' || continue  # skip non-scripts
    name="$(basename "$f")"
    desc=""
    if head -1 "$f" | grep -q 'python'; then
      desc="$(grep -m1 '^"""' "$f" | tr -d '\"')"
    fi
    [[ -z "$desc" ]] && desc="$(sed -n '2p' "$f" | grep '—' | sed 's/^#[[:space:]]*//' | sed 's/.*—[[:space:]]*//')"
    [[ -z "$desc" ]] && desc="$(grep -m1 '^#[^!]' "$f" | sed 's/^#[[:space:]]*//')"
    printf "  %-24s %s\n" "$name" "$desc"
  done
  printf "\n"
}
