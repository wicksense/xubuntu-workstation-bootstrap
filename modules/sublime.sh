install_sublime() {
  local dry_run="$1"

  # shellcheck disable=SC1091
  source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/snap.sh"
  if ! ensure_snap "$dry_run"; then
    echo "Skipping Sublime install (snap unavailable)"
    return
  fi

  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] sudo snap install sublime-text --classic"
    return
  fi

  sudo snap install sublime-text --classic || true
}
