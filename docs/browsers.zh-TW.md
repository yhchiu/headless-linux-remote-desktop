# 瀏覽器

[返回 README](../README.zh-TW.md) · [English](browsers.md)

在虛擬機器的專案目錄下執行安裝腳本。可指定一個或多個瀏覽器名稱，名稱之間以空格分隔。

```bash
sudo bash scripts/install-browsers.sh chrome chromium firefox
```

| 參數 | Debian 13 | Ubuntu 26.04 |
| --- | --- | --- |
| `chrome` | Google Chrome 穩定版（.deb） | Google Chrome 穩定版（.deb） |
| `chromium` | 透過 APT 安裝 Chromium | 透過 Snap Store 安裝 Chromium |
| `firefox` | 透過 APT 安裝 Firefox ESR | 透過 Snap Store 安裝 Firefox |

- Chrome 安裝腳本接受 `amd64` 和 `arm64` 架構，會向 Google 下載對應套件。套件會設定 APT，以便日後更新。
- 在 Ubuntu 上選擇 Chromium 或 Firefox 時，腳本會安裝 `snapd`，並需要連線至 Snap Store。

安裝後，從遠端桌面的應用程式選單啟動瀏覽器。若使用 KasmVNC，連線時使用的是自己電腦上的瀏覽器，無須為了連線而在虛擬機器內安裝瀏覽器。
