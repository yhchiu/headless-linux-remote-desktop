# Diagnostics and troubleshooting

[README](../README.md) · [繁體中文](diagnostics.zh-TW.md)

Run these checks on the VM over SSH or from the console. If the service is running and listening on the expected port, check the VM address and [private network access](security.md).

## Debian xrdp

Check both services and their logs for the current boot. If the client reaches the login screen, choose **Xorg** and use a non-root account with a password.

```bash
sudo systemctl status xrdp xrdp-sesman
sudo journalctl -u xrdp -u xrdp-sesman -b -n 100 --no-pager
sudo ss -lntp 'sport = :3389'
```

## Debian KasmVNC

Replace `dev` with the desktop owner. Check for `Linger=yes`, an active user service and a listener on TCP 8444. Use a browser with HTTPS to connect to display `:1`.

```bash
loginctl show-user dev -p Linger
sudo -u dev env XDG_RUNTIME_DIR=/run/user/$(id -u dev) \
  systemctl --user status 'kasmvncserver@:1.service'
sudo ss -lntp 'sport = :8444'
```

If the installer stops at package selection or detects custom configuration files, see [KasmVNC packages and configuration](kasmvnc.md).

## Ubuntu GNOME Remote Login

From the project directory, check the RDP configuration, GDM and the system service.

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh --status
sudo grdctl --system status
sudo systemctl status gdm3 gnome-remote-desktop
sudo journalctl -u gdm3 -u gnome-remote-desktop -b -n 100 --no-pager
sudo ss -lntp 'sport = :3389'
```

| Symptom | What to check |
| --- | --- |
| No RDP listener | Check the service journal and [gateway credentials](gnome-remote-login.md). |
| Port already in use | Identify the process on 3389. Check whether xrdp is active. |
| Gateway accepts the login but the desktop fails to start | Check GDM and confirm the Linux account has a password. SSH keys alone cannot complete this login. |
| Authentication fails after a reboot | Check the journal for TPM or credential storage errors. A GKeyFile fallback warning alone can be normal on a VM without a TPM. |
| Client disconnects during login | Try a current FreeRDP or Windows client and check the journal for server redirection errors. |
| Software rendering | A VM without GPU passthrough may use Mesa/llvmpipe for 3D rendering. RDP encoding is a separate process. |
