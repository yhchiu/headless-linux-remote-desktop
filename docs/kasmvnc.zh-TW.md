# KasmVNC 套件與設定

[返回 README](../README.zh-TW.md) · [English](kasmvnc.md)

## 選擇桌面與帳號

在 Debian 13 上，使用 `--user` 指定擁有桌面的既有非 root 帳號。若省略此參數，安裝程式會使用執行 sudo 的非 root 帳號。預設桌面為 XFCE，以下範例為 `dev` 安裝 KDE Plasma。

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh --server kasmvnc --desktop kde --user dev
```

安裝程式會為顯示器 `:1` 建立常駐的使用者服務，透過 HTTPS 連接埠 8444 提供桌面。首次執行時會提示設定獨立的網頁密碼，日後重新執行會保留既有的密碼檔。

## 使用本機套件

安裝程式會依照腳本指定的 KasmVNC 版本與虛擬機器架構，尋找唯一相符的 Debian 13（Trixie）發行套件，並驗證 GitHub 公布的 SHA-256 校驗碼。找不到符合條件的套件時會停止安裝，不會改用 Debian 12（Bookworm）套件。

若已有可信任的 Trixie 版 `kasmvncserver` 套件，請將下列路徑與校驗碼換成實際值。安裝程式會檢查套件名稱與架構，提供 `--kasm-sha256` 後也會核對檔案的校驗碼。

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh \
  --server kasmvnc --user dev \
  --kasm-package /path/to/kasmvncserver_trixie_VERSION_amd64.deb \
  --kasm-sha256 YOUR_64_CHARACTER_SHA256
```

另請參閱 [KasmVNC 發行套件](https://github.com/kasmtech/KasmVNC/releases)與[官方安裝指南](https://docs.kasmvnc.com/docs/install/)。

## 套用啟動設定

安裝程式會重寫由它管理的 `~/.vnc/xstartup` 和 `~/.vnc/kasmvnc.yaml`。若遇到沒有管理標記的自訂檔案，安裝程式會停止。重新執行前請先備份手動修改的內容。

安裝程式會保留執行中的桌面。若要套用桌面或[輸入法](input-methods.zh-TW.md)設定，請先儲存工作並登出桌面，再以桌面帳號透過 SSH 登入，重新啟動使用者服務後用瀏覽器連線。

```bash
systemctl --user restart 'kasmvncserver@:1.service'
```
