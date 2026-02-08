install_xrdp() {
  local dry_run="$1"

  local version="${XRDP_INSTALLER_VERSION:-1.5.6}"
  local zip_url="https://www.c-nergy.be/downloads/xRDP/xrdp-installer-${version}.zip"
  local workdir="${XRDP_WORKDIR:-$HOME/Downloads}"
  local zip_path="$workdir/xrdp-installer-${version}.zip"
  local sh_path="$workdir/xrdp-installer-${version}.sh"
  local flags="${XRDP_FLAGS:--c -s}"

  echo "XRDP installer source: $zip_url"
  echo "Flags: $flags"
  echo "Note: c-nergy script must run as a normal user (not root/sudo)."

  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] mkdir -p '$workdir'"
    echo "[dry-run] wget -O '$zip_path' '$zip_url'"
    echo "[dry-run] unzip -o '$zip_path' -d '$workdir'"
    echo "[dry-run] chmod +x '$sh_path'"
    echo "[dry-run] bash '$sh_path' $flags"
    return
  fi

  read -r -p "Proceed with c-nergy XRDP installer (${version}) now? [y/N] " ans
  if [[ ! "$ans" =~ ^[Yy]$ ]]; then
    echo "Skipping XRDP setup"
    return
  fi

  mkdir -p "$workdir"
  wget -O "$zip_path" "$zip_url"
  unzip -o "$zip_path" -d "$workdir"

  if [[ ! -f "$sh_path" ]]; then
    echo "Expected script not found: $sh_path"
    echo "Please verify the installer version (XRDP_INSTALLER_VERSION)."
    return 1
  fi

  chmod +x "$sh_path"
  (
    cd "$workdir"
    bash "$sh_path" $flags
  )

  echo "XRDP installer finished. Recommended: reboot before testing RDP."
}
