# 無螢幕 Linux 遠端桌面安裝指南

[English](README.md) · **繁體中文**

## 特色

在 Linux 虛擬機器上安裝遠端桌面，無需實體螢幕或 GPU 直通。服務會隨系統開機啟動，斷線後重新連線即可繼續使用原本執行中的應用程式。

| 系統 | 遠端桌面服務 | 用戶端 | 桌面環境 | TCP 連接埠 |
| --- | --- | --- | --- | --- |
| Debian 13 (Trixie) | xrdp (Xorg) | RDP | XFCE、MATE、Cinnamon、KDE Plasma | 3389 |
| Debian 13 (Trixie) | KasmVNC (Xvnc) | 網頁瀏覽器（HTTPS） | XFCE、MATE、Cinnamon、KDE Plasma | 8444 |
| Ubuntu 26.04 LTS (Resolute) | GNOME 遠端登入（Wayland） | RDP | GNOME | 3389 |

## 安裝

請在虛擬機器上使用具備 sudo 權限的非 root 帳號，並將所選服務的連接埠限制在 Tailscale 等可信任的私人網路內。帳號、VPN 和防火牆規則需自行設定，詳見[安全與網路設定](docs/security.zh-TW.md)。

在虛擬機器上複製或解壓縮本專案，並在專案目錄下執行安裝指令。

```bash
git clone https://github.com/yhchiu/headless-linux-remote-desktop.git
cd headless-linux-remote-desktop
```

依照作業系統**選擇一種安裝方式**。請將範例中的 `dev` 換成要使用桌面的 Linux 帳號。

### Debian 13 搭配 xrdp

請先確認桌面帳號已設定 Linux 密碼。下列指令預設安裝 xrdp 與 XFCE。若要選擇其他桌面，請在指令後加上 `--desktop mate`、`--desktop cinnamon` 或 `--desktop kde`。

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh
```

### Debian 13 搭配 KasmVNC

在互動式終端機執行下列指令，依提示設定獨立的網頁登入密碼。桌面選項與 xrdp 相同。若找不到相符的 Trixie 套件，請參閱 [KasmVNC 套件與設定](docs/kasmvnc.zh-TW.md)。

```bash
sudo bash scripts/debian13-remote-desktop-setup.sh --server kasmvnc --user dev
```

### Ubuntu 26.04 搭配 GNOME 遠端登入

在互動式終端機執行下列指令，依提示設定 RDP 閘道帳號與密碼。預設安裝 `ubuntu-desktop-minimal`，若要安裝完整的 Ubuntu 桌面，請在指令後加上 `--desktop full`。

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh
```

若 Linux 帳號平時只用 SSH 金鑰登入，請用 `sudo passwd dev` 設定登入密碼。首次安裝桌面後，請確認可透過 SSH 或主控台登入，再重新啟動虛擬機器。重新執行安裝程式或變更密碼的方式請參閱 [GNOME 遠端登入設定](docs/gnome-remote-login.zh-TW.md)。

## 使用方法

### 連線與登入

在自己的電腦上，將 `100.x.y.z` 換成虛擬機器的私人 IP 位址。若使用 xrdp 或 GNOME 遠端登入，請用 RDP 用戶端連線至連接埠 3389。Windows 使用者可執行下列指令。

```powershell
mstsc /v:100.x.y.z
```

| 方案 | 登入方式 |
| --- | --- |
| xrdp | 選擇 **Xorg**，輸入 Linux 帳號與密碼。 |
| KasmVNC | 用瀏覽器開啟 `https://100.x.y.z:8444/`，輸入 `--user` 指定的帳號與 KasmVNC 網頁密碼。 |
| GNOME 遠端登入 | 先輸入 RDP 閘道帳號與密碼，再於 GDM 登入畫面輸入 Ubuntu 帳號與密碼。 |

若要保留執行中的應用程式，請選擇**中斷連線**。登出或重新開機會結束工作階段。

### 選用的瀏覽器與輸入法

確認能登入遠端桌面後，再依需求於虛擬機器上執行下列指令。只需保留想安裝的套件所對應的參數。

安裝[瀏覽器](docs/browsers.zh-TW.md)後，即可從桌面的應用程式選單啟動。

```bash
sudo bash scripts/install-browsers.sh chrome chromium firefox
```

以下範例會安裝新注音與新酷音。安裝後，請使用桌面帳號[啟用輸入法](docs/input-methods.zh-TW.md)。

```bash
sudo bash scripts/install-input-methods.sh zh-TW chewing
```

## 相關文件

- [安全與網路設定](docs/security.zh-TW.md)
- [診斷與疑難排解](docs/diagnostics.zh-TW.md)
- [專案目錄結構](docs/repository-layout.zh-TW.md)
- [開發與測試](docs/development.zh-TW.md)
- [GNU GPL v3 授權條款 © Yu-Hsiung Chiu](LICENSE)
