# SignalDesk · 模擬火車世界修改器 · Train Sim World 6 / 7（TSW6 / TSW7）

[English](README.md) · [简体中文](README.zh-CN.md) · **繁體中文** · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [Русский](README.ru.md)

**TSW 轉轍器與號誌修改器**，支援《模擬列車世界》全線地圖、A* 進路規劃與遠端調度。

**[▶ 觀看實機示範 · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **[專案授權條款](LICENSE.md) · [商業授權申請](COMMERCIAL.md)**
>
> **官方原版完全免費。如遇未經授權的轉售，請申請退款並檢舉賣家。**
>
> **禁止將本儲存庫原樣轉載、鏡像或打包上傳至 CSDN、Gitee、GitLab 等其他公開程式碼、下載或內容平台，即使免費或註明出處也不例外。請分享原始連結。** [GitHub · YileinaPiFa/SignalDesk](https://github.com/YileinaPiFa/SignalDesk)

這是 YLNPF Studio 製作的第三方調度工具。你可以駕駛列車，讓朋友用手機或電腦操作轉轍器與號誌。

**v2.2 · 1122 · Windows x64**　[QQ 1819902558](https://qm.qq.com/q/wohYqRYG1G)

## 專案授權條款

允許非商業修改與二次開發，僅供本人自用可不公開原始碼。向他人散布或提供網路服務時，須依本條款免費公開對應的完整用戶端與伺服器端原始碼，保留作者署名與原始儲存庫連結。商用須事先取得書面授權。閉源商用須在簽署的協議中明確取得商用許可及公開原始碼的豁免。

[專案授權條款](LICENSE.md) · [商業授權申請](COMMERCIAL.md) · [tsnbaka@Gmail.com](mailto:tsnbaka@Gmail.com) · Discord **ylnpf01**

第三方元件依各自授權條款使用。遊戲及 DLC 屬各自權利人所有，未隨附。

## 功能

- 拖曳縮放地圖、跟隨列車、查看月台與鎖定狀態，操作轉轍器、號誌及支援的平交道。
- 選擇目的地後預覽 A* 進路，確認後套用。偏離時可重新規劃。號誌支援預設、自動辨識及手動輸入，學習結果保存在本機。
- 實驗性 CTC 顯示列車位置及進路占用情況，開發以主地圖為主。

僅供模擬，支援程度依路線及車輛而異。綠燈不代表進路已鎖定。自動測試、一路綠燈及排列進路可能影響其他列車，建議先在自由駕駛中測試。

## 快速開始

1. 關閉遊戲，檢查現有 UE4SS 模組，在安裝程式選取含 WindowsNoEditor 的 TSW 6 或 7 資料夾。
2. 進入路線後在遊戲電腦開啟[本機地圖](http://127.0.0.1:28761/)，可與桌面面板並用。點選標記或清單項目，再點空白處收起面板。
3. 安裝時啟用區域網路控制，點 **局域网** 查看網址。無需配對，僅限可信網路。

### 遠端調度

預設啟動時連線至中繼伺服器，可在 **远程调度** 關閉，不影響區域網路。用 **复制邀请** 私下分享一次性連結，或選 **复制配对码**。

開啟連結即送出申請，也可在[配對頁面](https://trainsimworldpanel.ylnpf.cn/)輸入暱稱與 12 位配對碼。有效期 10 分鐘。核對雙方識別碼後，於 45 秒內在 Windows 同意。

同時限一位遠端調度員，本機及區域網路仍可操作。**立即收回** 不會復原指令，請檢查 **一路绿灯** 等模式。HTTPS 中繼可讀取 IP、遊戲資料與指令。

## 原始碼與建置

[遊戲腳本](SignalDesk-Source/Scripts/) · [網頁與 A*](SignalDesk-Source/WebUI/) · [桌面面板](SignalDesk-Source/Desk.cs) · [安裝程式](SignalDesk-Source/Setup.cs) · [封裝驗證](SignalDesk-Source/Bundle.cs) · [中繼](relay/)

GitHub 原始碼 ZIP 無法直接安裝。另將 SignalDesk-Dependencies.zip 解壓至根目錄，內含 UE4SS、UEHelpers、嵌入式 Python 3.12 及授權文件。deps 全部會被打包。

```text
SignalDesk/
├── SignalDesk-Source/
│   ├── build.cmd
│   └── build.py
├── deps/
│   ├── dwmapi.dll
│   └── ue4ss/
│       ├── UE4SS.dll
│       └── Mods/SignalDesk/runtime/python.exe
└── relay/
```

在 Windows 根專案目錄使用 .NET Framework 4.x x64 C# 編譯器執行下列指令。每次產生新資源金鑰與未簽章的 SignalDesk-Source/dist/SignalDesk-Setup.exe。

```powershell
.\SignalDesk-Source\build.cmd
```

[Train Sim World 6 / 7 調度台](SignalDesk-Source/README.md) · [Node.js](relay/README.txt)

使用 Node.js 20+ 執行 node relay/server.cjs 測試。對外部署須修改網域、憑證路徑及用戶端網址，請勿公開管理連接埠。

---

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
