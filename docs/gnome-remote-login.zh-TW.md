# GNOME 遠端登入設定

[返回 README](../README.zh-TW.md) · [English](gnome-remote-login.md)

## 登入流程

Ubuntu 26.04 安裝程式會設定全系統的 GNOME 遠端登入，啟用 GDM，並將 systemd 預設啟動目標設為 `graphical.target`，讓系統開機後就能顯示登入畫面。虛擬機器無須設定自動登入，也無須事先開啟桌面工作階段。

連線時先輸入 RDP 閘道帳號與密碼，再用 Linux 帳號與密碼登入 GDM。GNOME 桌面分享和 xrdp 屬於其他服務。若 xrdp、LightDM 或 SDDM 正在執行，安裝程式會停止。

## 選擇套件組合

預設的 `--desktop minimal` 會安裝 `ubuntu-desktop-minimal`。若要安裝完整的 `ubuntu-desktop`，請執行下列指令。

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh --desktop full
```

## 保留或變更閘道帳號與密碼

首次設定成功後，若要沿用既有的閘道帳號與密碼，可使用下列選項。此選項會略過建立與驗證登入資料的步驟。

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh --skip-credentials
```

若要變更閘道帳號或密碼，請在互動式終端機重新執行安裝程式，省略 `--skip-credentials`。儲存新的登入資料後，安裝程式會重新啟動 `gnome-remote-desktop`，中斷現有的 RDP 連線。程式會沿用既有的 TLS 憑證與私鑰，不會自動更新憑證。

服務檢查方式請參閱[診斷與疑難排解](diagnostics.zh-TW.md)。另可查閱 [Ubuntu 26.04 RDP 指南](https://ubuntu.com/aws/docs/aws-how-to/instances/launch-ubuntu-desktop/)與 [GNOME 遠端桌面設定文件](https://github.com/GNOME/gnome-remote-desktop/blob/main/docs/configuration.md)。
