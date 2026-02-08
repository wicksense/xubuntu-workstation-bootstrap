# xubuntu-workstation-bootstrap

Idempotent bootstrap script for fresh **Xubuntu** installs.

This sets up a baseline workstation with:
- OpenSSH server
- XRDP (via c-nergy installer script flow)
- Sublime Text
- VS Code
- htop

## Quick start

```bash
git clone https://github.com/wicksense/xubuntu-workstation-bootstrap.git
cd xubuntu-workstation-bootstrap
cp config.env.example config.env
chmod +x bootstrap.sh
./bootstrap.sh --full
```

## Modes

- `--minimal` → core tools only (no XRDP)
- `--full` → full setup (includes XRDP module)
- `--dry-run` → print actions without applying changes

## Notes

- Script is designed to be **safe to re-run**.
- XRDP module uses c-nergy installer flow (download zip -> unzip -> chmod -> run as normal user).
- Logs are written to `~/bootstrap-logs/`.

## Included packages

See `packages.txt`.

## Security

- SSH is enabled, but no aggressive hardening is applied by default.
- Review `modules/ssh.sh` and adjust for your environment.

## License

MIT


## XRDP module defaults

- `XRDP_INSTALLER_VERSION=1.5.6`
- `XRDP_FLAGS="-c -s"`

Adjust these in `config.env` if needed.


## Snap behavior

Set `SNAP_POLICY` in `config.env`:
- `auto` (default): install `snapd` automatically if missing
- `prompt`: ask before installing `snapd`
- `skip`: do not install `snapd`; skip snap-based apps
