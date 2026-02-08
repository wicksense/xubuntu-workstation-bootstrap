install_vscode() {
  local dry_run="$1"

  # shellcheck disable=SC1091
  source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/snap.sh"
  if ! ensure_snap "$dry_run"; then
    echo "Skipping VS Code install (snap unavailable)"
    return
  fi

  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] sudo snap install code --classic"
    return
  fi

  sudo snap install code --classic || true
}
