install_vscode() {
  local dry_run="$1"
  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] install code via snap"
    return
  fi

  if command -v snap >/dev/null 2>&1; then
    sudo snap install code --classic || true
  else
    echo "snap not found; skipping VS Code install"
  fi
}
