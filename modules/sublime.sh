install_sublime() {
  local dry_run="$1"
  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] install sublime-text via snap"
    return
  fi

  if command -v snap >/dev/null 2>&1; then
    sudo snap install sublime-text --classic || true
  else
    echo "snap not found; skipping Sublime install"
  fi
}
