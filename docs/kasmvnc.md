# KasmVNC packages and configuration

[README](../README.md) · [繁體中文](kasmvnc.zh-TW.md)

## Choose a desktop and account

On Debian 13, use `--user` to select the existing non-root account that owns the desktop. If omitted, the installer uses the non-root sudo caller. XFCE is the default. This example installs KDE Plasma for `dev`.

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh --server kasmvnc --desktop kde --user dev
```

The installer creates a persistent user service for display `:1` on HTTPS port 8444. The first run prompts for a separate web password. Later runs preserve an existing password file.

## Use a local package

The installer looks for a single Debian 13 (Trixie) release asset matching the pinned KasmVNC version and the VM architecture. It verifies the SHA-256 digest published on GitHub. If no matching asset is available, it stops without falling back to Debian 12 (Bookworm).

For a verified local build, replace the path and checksum with those for your Trixie `kasmvncserver` package. The installer checks the package name and architecture. Supply `--kasm-sha256` to verify the file against the expected digest.

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh \
  --server kasmvnc --user dev \
  --kasm-package /path/to/kasmvncserver_trixie_VERSION_amd64.deb \
  --kasm-sha256 YOUR_64_CHARACTER_SHA256
```

See [KasmVNC release assets](https://github.com/kasmtech/KasmVNC/releases) and the [installation guide](https://docs.kasmvnc.com/docs/install/).

## Apply startup changes

The installer rewrites managed copies of `~/.vnc/xstartup` and `~/.vnc/kasmvnc.yaml`. It stops if it finds custom files without its management marker. Back up any edits before rerunning setup.

The installer leaves an active desktop running. To apply desktop or [input method](input-methods.md) changes, save your work and log out of the desktop. From an SSH session as the desktop owner, restart the user service and reconnect in your browser.

```bash
systemctl --user restart 'kasmvncserver@:1.service'
```
