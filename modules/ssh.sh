install_ssh() {
  local dry_run="$1"
  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] sudo apt-get install -y openssh-server"
    echo "[dry-run] sudo systemctl enable --now ssh"
    return
  fi

  sudo apt-get install -y openssh-server
  sudo systemctl enable --now ssh
  sudo systemctl status ssh --no-pager || true
}
