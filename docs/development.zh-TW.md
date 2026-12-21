# 開發與測試

[返回 README](../README.zh-TW.md) · [English](development.md)

## 執行檢查

在 Linux 上進入專案根目錄，執行與 [GitHub Actions](../.github/workflows/check.yml) 相同的指令。

```bash
make check
```

[測試腳本](../tests/run.sh)會檢查桌面安裝程式的 Bash 語法、說明輸出、版本格式與無效參數處理，再執行 [tests/regression](../tests/regression/) 下的所有回歸測試，涵蓋瀏覽器與輸入法安裝腳本。

## 沙箱運作方式

[沙箱工具](../tests/lib/sandbox.sh)會建立暫時的掛載命名空間，提供測試用的作業系統資訊，並模擬套件、帳號與服務管理指令。回歸測試執行安裝腳本時，不會在主機上安裝套件。

測試環境須支援 `unshare --user --map-root-user --mount` 或 `sudo -n unshare --mount`。若兩者都無法執行，請改在支援掛載命名空間的 Linux 虛擬機器中執行測試。

## 驗證桌面登入

端對端測試需要可連網的 Debian 13 與 Ubuntu 26.04 虛擬機器。依照[安裝與登入說明](../README.zh-TW.md)進入桌面，啟動應用程式，中斷連線後再重新連線，確認應用程式仍在執行。若有安裝瀏覽器或輸入法，也請在桌面中實際操作確認。

原始碼位置請參閱[專案目錄結構](repository-layout.zh-TW.md)。既有問題的調查過程請參閱[安裝程式修正紀錄（英文）](plans/20261113_fix-h001-h003/README.md)。
