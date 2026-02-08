ensure_snap() {
  local dry_run="$1"
  local snap_policy="${SNAP_POLICY:-auto}" # auto|prompt|skip

  if command -v snap >/dev/null 2>&1; then
    return 0
  fi

  case "$snap_policy" in
    skip)
      echo "snap not found; SNAP_POLICY=skip so snap-based installs will be skipped"
      return 1
      ;;
    prompt)
      read -r -p "snap not found. Install snapd now? [Y/n] " ans
      if [[ "$ans" =~ ^[Nn]$ ]]; then
        echo "Skipping snapd install by user choice"
        return 1
      fi
      ;;
    auto)
      ;;
    *)
      echo "Unknown SNAP_POLICY='$snap_policy' (expected auto|prompt|skip). Using auto."
      ;;
  esac

  if [[ "$dry_run" == "true" ]]; then
    echo "[dry-run] sudo apt-get install -y snapd"
    echo "[dry-run] sudo systemctl enable --now snapd"
    echo "[dry-run] sudo systemctl enable --now snapd.socket"
    return 0
  fi

  sudo apt-get install -y snapd
  sudo systemctl enable --now snapd || true
  sudo systemctl enable --now snapd.socket || true
  # ensure snap binary is ready
  if ! command -v snap >/dev/null 2>&1; then
    export PATH="$PATH:/snap/bin"
  fi

  if command -v snap >/dev/null 2>&1; then
    return 0
  fi

  echo "snap installation attempted but snap command is still unavailable."
  echo "Try logging out/in or rebooting, then re-run bootstrap."
  return 1
}
