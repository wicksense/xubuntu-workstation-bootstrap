#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$HOME/bootstrap-logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/xubuntu-bootstrap-$(date +%Y%m%d-%H%M%S).log"

MODE="full"
DRY_RUN=false

run() {
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] $*" | tee -a "$LOG_FILE"
  else
    echo "[run] $*" | tee -a "$LOG_FILE"
    eval "$@" 2>&1 | tee -a "$LOG_FILE"
  fi
}

usage() {
  cat <<USAGE
Usage: ./bootstrap.sh [--minimal|--full] [--dry-run]
USAGE
}

for arg in "$@"; do
  case "$arg" in
    --minimal) MODE="minimal" ;;
    --full) MODE="full" ;;
    --dry-run) DRY_RUN=true ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown arg: $arg"; usage; exit 1 ;;
  esac
done

if [[ -f "$ROOT_DIR/config.env" ]]; then
  # shellcheck disable=SC1091
  source "$ROOT_DIR/config.env"
else
  # shellcheck disable=SC1091
  source "$ROOT_DIR/config.env.example"
fi

echo "Logging to: $LOG_FILE"

echo "==> Updating apt index"
run "sudo apt-get update"

echo "==> Installing base packages"
while IFS= read -r pkg; do
  [[ -z "$pkg" ]] && continue
  run "sudo apt-get install -y $pkg"
done < "$ROOT_DIR/packages.txt"

if [[ "${INSTALL_HTOP:-true}" == "true" ]]; then
  run "sudo apt-get install -y htop"
fi

if [[ "${INSTALL_SSH:-true}" == "true" ]]; then
  # shellcheck disable=SC1091
  source "$ROOT_DIR/modules/ssh.sh"
  install_ssh "$DRY_RUN"
fi

if [[ "${INSTALL_SUBLIME:-true}" == "true" ]]; then
  # shellcheck disable=SC1091
  source "$ROOT_DIR/modules/sublime.sh"
  install_sublime "$DRY_RUN"
fi

if [[ "${INSTALL_VSCODE:-true}" == "true" ]]; then
  # shellcheck disable=SC1091
  source "$ROOT_DIR/modules/vscode.sh"
  install_vscode "$DRY_RUN"
fi

if [[ "$MODE" == "full" && "${INSTALL_XRDP:-true}" == "true" ]]; then
  # shellcheck disable=SC1091
  source "$ROOT_DIR/modules/xrdp.sh"
  install_xrdp "$DRY_RUN"
fi

echo "Done. Log: $LOG_FILE"
