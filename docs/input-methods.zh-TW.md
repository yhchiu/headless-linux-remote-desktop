# 輸入法

[返回 README](../README.zh-TW.md) · [English](input-methods.md)

## 在虛擬機器上安裝 IBus 輸入法

在專案目錄下執行腳本，可指定一個或多個參數。腳本會安裝 IBus、`im-config`、所選的輸入法和所需字型。

| 參數 | 輸入法 |
| --- | --- |
| `zh-TW` | 繁體中文新注音 |
| `zh-CN` | 簡體中文智慧拼音 |
| `ja` | 日文 Mozc |
| `ko` | 韓文 Hangul |
| `vi` | 越南文 Unikey |
| `cangjie` | 繁體中文倉頡與速成 |
| `chewing` | 繁體中文新酷音 |

以下範例會同時安裝新注音和新酷音。

```bash
sudo bash scripts/install-input-methods.sh zh-TW chewing
```

## 為桌面使用者啟用輸入法

登出前請先儲存工作。以下步驟請使用桌面帳號操作，無須加上 sudo。若只是中斷連線再連回原本的工作階段，仍會沿用舊設定。

### Ubuntu GNOME

1. 登出桌面後重新登入。
2. 開啟「設定 → 鍵盤 → 輸入來源」，新增所需的輸入法。
3. 按 **Super+Space** 切換輸入來源。

### Debian xrdp

1. 在桌面的終端機執行 `im-config -n ibus`。
2. 登出桌面後重新登入。
3. 執行 `ibus-setup`，在「輸入法」分頁新增所需的輸入法。

### Debian KasmVNC

KasmVNC 啟動桌面時會略過 Xsession。請先完成 KasmVNC 安裝，讓安裝程式建立 `~/.vnc/xstartup`。

1. 編輯 `~/.vnc/xstartup`，在 `exec /usr/bin/dbus-launch` 的上一行加入以下設定。

   ```sh
   export GTK_IM_MODULE=ibus QT_IM_MODULE=ibus XMODIFIERS=@im=ibus
   ```

2. 啟動新的 [KasmVNC 工作階段](kasmvnc.zh-TW.md)，在桌面的終端機執行 `ibus-daemon -drx`。
3. 執行 `ibus-setup`，在「輸入法」分頁新增所需的輸入法。
4. 將 `ibus-daemon -drx` 加入桌面環境的自動啟動清單，讓日後的工作階段自動啟動 IBus。

重新執行 KasmVNC 安裝程式會重寫由它管理的啟動檔，完成後請重新加入上述 `export` 設定。
