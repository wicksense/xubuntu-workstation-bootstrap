install_xrdp() {
  local dry_run="$1"
  local cnergy_url="https://c-nergy.be/blog/?cat=79"

  echo "XRDP installer source: $cnergy_url"
  echo "This module is intentionally conservative and asks before running external scripts."

  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] would fetch latest script guidance from c-nergy"
    return
  fi

  read -r -p "Proceed with XRDP setup using latest c-nergy guidance? [y/N] " ans
  if [[ ! "$ans" =~ ^[Yy]$ ]]; then
    echo "Skipping XRDP setup"
    return
  fi

  # Baseline xrdp package install; user can apply latest c-nergy customization after.
  sudo apt-get install -y xrdp
  sudo systemctl enable --now xrdp
  sudo systemctl status xrdp --no-pager || true

  echo "Installed baseline xrdp. For latest script/customizations, follow: $cnergy_url"
}
