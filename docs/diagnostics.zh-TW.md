# 診斷與疑難排解

[返回 README](../README.zh-TW.md) · [English](diagnostics.md)

透過 SSH 或主控台在虛擬機器上執行下列檢查。若服務正在執行且已監聽預期的連接埠，請檢查虛擬機器位址與[私人網路存取設定](security.zh-TW.md)。

## Debian xrdp

檢查兩個服務的狀態與本次開機後的日誌。若已看到登入畫面，請選擇 **Xorg**，並使用已設定密碼的非 root 帳號登入。

```bash
sudo systemctl status xrdp xrdp-sesman
sudo journalctl -u xrdp -u xrdp-sesman -b -n 100 --no-pager
sudo ss -lntp 'sport = :3389'
```

## Debian KasmVNC

將 `dev` 換成桌面使用者的帳號。確認輸出包含 `Linger=yes`、使用者服務正在執行，且 TCP 8444 已開始監聽。請用瀏覽器透過 HTTPS 連線至顯示器 `:1`。

```bash
loginctl show-user dev -p Linger
sudo -u dev env XDG_RUNTIME_DIR=/run/user/$(id -u dev) \
  systemctl --user status 'kasmvncserver@:1.service'
sudo ss -lntp 'sport = :8444'
```

若安裝程式在選擇套件時停止，或偵測到自訂設定檔，請參閱 [KasmVNC 套件與設定](kasmvnc.zh-TW.md)。

## Ubuntu GNOME 遠端登入

在專案目錄下檢查 RDP 設定、GDM 與系統服務。

```bash
sudo bash scripts/ubuntu2604-gnome-rdp-setup.sh --status
sudo grdctl --system status
sudo systemctl status gdm3 gnome-remote-desktop
sudo journalctl -u gdm3 -u gnome-remote-desktop -b -n 100 --no-pager
sudo ss -lntp 'sport = :3389'
```

| 症狀 | 檢查方式 |
| --- | --- |
| RDP 未監聽連接埠 | 檢查服務日誌與[閘道登入資料](gnome-remote-login.zh-TW.md)。 |
| 連接埠已被占用 | 確認哪個程序正在使用 3389，並檢查 xrdp 是否正在執行。 |
| 通過閘道驗證後仍無法進入桌面 | 檢查 GDM，並確認 Linux 帳號已設定密碼。僅憑 SSH 金鑰無法完成登入。 |
| 重新開機後驗證失敗 | 在日誌中尋找 TPM 或登入資料儲存錯誤。沒有 TPM 的虛擬機器可能出現改用 GKeyFile 的警告，單憑此警告無法判定故障。 |
| 登入時用戶端斷線 | 嘗試新版 FreeRDP 或 Windows 用戶端，並檢查日誌是否有伺服器重新導向錯誤。 |
| 桌面使用軟體繪圖 | 未使用 GPU 直通的虛擬機器可能透過 Mesa/llvmpipe 進行 3D 繪圖。RDP 編碼是另一項獨立的作業。 |
