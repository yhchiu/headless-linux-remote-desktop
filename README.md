# Headless Linux Remote Desktop Setup

**English** · [繁體中文](README.zh-TW.md)

## Features

Install a remote desktop on a Linux VM without a physical monitor or GPU passthrough. Services start at boot. You can disconnect and return to running applications later.

| System | Remote desktop | Client | Desktop environment | TCP port |
| --- | --- | --- | --- | --- |
| Debian 13 (Trixie) | xrdp (Xorg) | RDP | XFCE, MATE, Cinnamon, KDE Plasma | 3389 |
| Debian 13 (Trixie) | KasmVNC (Xvnc) | Web browser over HTTPS | XFCE, MATE, Cinnamon, KDE Plasma | 8444 |
| Ubuntu 26.04 LTS (Resolute) | GNOME Remote Login (Wayland) | RDP | GNOME | 3389 |

## Installation

On the VM, use an existing non-root account with sudo access. Restrict the selected port to a trusted private network such as Tailscale. The installers leave accounts, VPN setup and firewall rules to you. See [Security and networking](docs/security.md).

Clone the repository or extract it on the VM. Run the commands from the project directory.

```bash
git clone https://github.com/yhchiu/headless-linux-remote-desktop.git
cd headless-linux-remote-desktop
```

**Choose one setup** for your OS. Replace `dev` with the Linux account that will use the desktop.

### Debian 13 with xrdp

Make sure the desktop account has a Linux password. The command below installs xrdp with XFCE. To choose another desktop, append `--desktop mate`, `--desktop cinnamon` or `--desktop kde`.

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh
```

### Debian 13 with KasmVNC

Run this command in an interactive terminal and set the separate web password when prompted. The same Debian desktop options apply. If the installer cannot find a matching Trixie package, see [KasmVNC packages and configuration](docs/kasmvnc.md).

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh --server kasmvnc --user dev
```

### Ubuntu 26.04 with GNOME Remote Login

Run this command in an interactive terminal and set the RDP gateway username and password when prompted. The default package is `ubuntu-desktop-minimal`. Append `--desktop full` for the full Ubuntu desktop.

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh
```

If the Linux account only uses SSH keys, set a login password with `sudo passwd dev`. After a fresh desktop installation, confirm you have SSH or console access and reboot the VM. See [GNOME Remote Login settings](docs/gnome-remote-login.md) for repeat installations and credential changes.

## Usage

### Connect and sign in

From your own computer, replace `100.x.y.z` with the VM's private IP address. For either RDP setup, connect to port 3389 with an RDP client. On Windows, run the following command.

```powershell
mstsc /v:100.x.y.z
```

| Setup | How to sign in |
| --- | --- |
| xrdp | Select **Xorg** and enter your Linux username and password. |
| KasmVNC | Open `https://100.x.y.z:8444/` in a browser and enter the username from `--user` and the KasmVNC web password. |
| GNOME Remote Login | Enter the RDP gateway credentials first. At the GDM login screen, enter your Ubuntu username and password. |

**Disconnect** to keep applications running. Logging out or rebooting ends the session.

### Optional browsers and input methods

Once you can sign in, run the examples you need on the VM. Keep only the arguments for the packages you want.

Install [web browsers](docs/browsers.md) and launch them from the desktop application menu.

```bash
sudo bash scripts/install-browsers.sh chrome chromium firefox
```

Install New Zhuyin and Chewing, then [enable the input methods](docs/input-methods.md) for your desktop account.

```bash
sudo bash scripts/install-input-methods.sh zh-TW chewing
```

## More documentation

- [Security and networking](docs/security.md)
- [Diagnostics and troubleshooting](docs/diagnostics.md)
- [Repository layout](docs/repository-layout.md)
- [Development and testing](docs/development.md)
- [GNU GPL v3 © Yu-Hsiung Chiu](LICENSE)
