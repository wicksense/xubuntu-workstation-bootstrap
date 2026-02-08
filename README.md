# xubuntu-workstation-bootstrap

Idempotent bootstrap script for fresh **Xubuntu** installs.

This sets up a baseline workstation with:
- OpenSSH server
- XRDP (via latest c-nergy script flow)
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
- XRDP module asks for confirmation before running external installer logic.
- Logs are written to `~/bootstrap-logs/`.

## Included packages

See `packages.txt`.

## Security

- SSH is enabled, but no aggressive hardening is applied by default.
- Review `modules/ssh.sh` and adjust for your environment.

## License

MIT
