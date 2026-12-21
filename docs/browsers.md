# Web browsers

[README](../README.md) · [繁體中文](browsers.zh-TW.md)

Run the helper on the VM from the project directory. Pass one or more browser names, separated by spaces.

```bash
sudo bash scripts/install-browsers.sh chrome chromium firefox
```

| Argument | Debian 13 | Ubuntu 26.04 |
| --- | --- | --- |
| `chrome` | Google Chrome Stable (.deb) | Google Chrome Stable (.deb) |
| `chromium` | Chromium from APT | Chromium from the Snap Store |
| `firefox` | Firefox ESR from APT | Firefox from the Snap Store |

- For Chrome, the script accepts `amd64` and `arm64` and requests the corresponding package from Google. The package configures APT for future updates.
- On Ubuntu, selecting Chromium or Firefox installs `snapd` and requires access to the Snap Store.

Open the browser from the application menu in your remote desktop. If you use KasmVNC, the browser you use to connect runs on your own computer. Installing a browser inside the VM is optional.
