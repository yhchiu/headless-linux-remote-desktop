# GNOME Remote Login settings

[README](../README.md) · [繁體中文](gnome-remote-login.zh-TW.md)

## How login works

The Ubuntu 26.04 installer configures system-wide GNOME Remote Login. It enables GDM and sets the default systemd target to `graphical.target` so the login screen is available at boot. The VM can start without automatic login or an existing desktop session.

Connect with the RDP gateway credentials, then sign in to GDM with a Linux account and password. GNOME Desktop Sharing and xrdp are separate services. The installer stops if xrdp, LightDM or SDDM is active.

## Choose the package set

The default `--desktop minimal` installs `ubuntu-desktop-minimal`. To install `ubuntu-desktop`, run the following command.

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh --desktop full
```

## Keep or change gateway credentials

After a successful setup, use this option to keep the existing gateway login. It skips both creation and validation of the credentials.

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh --skip-credentials
```

To change the gateway login, rerun the installer in an interactive terminal without `--skip-credentials`. After saving the credentials, the installer restarts `gnome-remote-desktop` and disconnects active RDP clients. It reuses the existing TLS certificate and key without automatically renewing them.

For service checks, see [Diagnostics](diagnostics.md). Upstream guides cover [Ubuntu 26.04 RDP](https://ubuntu.com/aws/docs/aws-how-to/instances/launch-ubuntu-desktop/) and [GNOME Remote Desktop configuration](https://github.com/GNOME/gnome-remote-desktop/blob/main/docs/configuration.md).
