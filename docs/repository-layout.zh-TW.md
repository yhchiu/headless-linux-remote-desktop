# 專案目錄結構

[返回 README](../README.zh-TW.md) · [English](repository-layout.md)

## 安裝腳本

| 腳本 | 用途 |
| --- | --- |
| [debian13-remote-desktop-setup.sh](../scripts/debian13-remote-desktop-setup.sh) | 在 Debian 13 上安裝搭配 xrdp 或 KasmVNC 的桌面。 |
| [ubuntu2604-gnome-rdp-setup.sh](../scripts/ubuntu2604-gnome-rdp-setup.sh) | 在 Ubuntu 26.04 上設定全系統的 GNOME 遠端登入。 |
| [install-browsers.sh](../scripts/install-browsers.sh) | 安裝指定的網頁瀏覽器。 |
| [install-input-methods.sh](../scripts/install-input-methods.sh) | 安裝 IBus 輸入法與字型。 |

## 文件與測試

| 路徑 | 內容 |
| --- | --- |
| [README.md](../README.md) 與 [README.zh-TW.md](../README.zh-TW.md) | 英文與繁體中文的安裝及使用指南。 |
| [docs/](./) | 各主題的說明文件。繁體中文檔名以 `.zh-TW.md` 結尾。 |
| [docs/plans/](plans/) | 歷來的實作計畫與問題紀錄。 |
| [Makefile](../Makefile) 與 [tests/run.sh](../tests/run.sh) | [開發與測試](development.zh-TW.md)的執行入口。 |
| [tests/lib/sandbox.sh](../tests/lib/sandbox.sh) | 共用的測試環境隔離工具。 |
| [tests/regression/](../tests/regression/) | 四支安裝腳本的回歸測試。 |
| [.github/workflows/check.yml](../.github/workflows/check.yml) | 推送變更或提出 Pull Request 時執行的持續整合流程。 |
| [LICENSE](../LICENSE) | GNU 通用公眾授權條款第 3 版。 |
