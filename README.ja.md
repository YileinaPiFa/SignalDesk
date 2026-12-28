# SignalDesk · Train Sim World 6 / 7（TSW6 / TSW7）信号・分岐器操作 MOD

[English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · **日本語** · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [Русский](README.ru.md)

**[▶ ゲーム内の操作動画を見る · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **[利用許諾](LICENSE.md) · [商用利用の申請](COMMERCIAL.md)**
>
> **公式版は無料です。無許可で販売された場合は返金を求め、販売者を通報してください。**
>
> **本リポジトリをそのまま CSDN、Gitee、GitLab など他の公開コード共有・配布・投稿サイトに転載、ミラーリング、圧縮して再配布することは禁止です。無料でも出典を明記しても同様です。元のリンクを共有してください。** [GitHub · YileinaPiFa/SignalDesk](https://github.com/YileinaPiFa/SignalDesk)

YLNPF Studio の非公式ツールです。運転中に友人がスマホや別の PC から分岐器や信号機を操作できます。

**v2.2 · 1122 · Windows x64**　[QQ 1819902558](https://qm.qq.com/q/wohYqRYG1G)

## 利用許諾

非営利の個人利用に限り、改変を非公開にできます。他者への配布やネットワークサービスの提供時は、本条件でクライアントとサーバー双方の対応する全ソースを無償公開し、著作者名と元のリポジトリへのリンクを保持してください。商用利用には事前の書面による許可が必要です。非公開での商用利用には、署名済み契約で公開義務の免除も明記する必要があります。

[利用許諾](LICENSE.md) · [商用利用の申請](COMMERCIAL.md) · [tsnbaka@Gmail.com](mailto:tsnbaka@Gmail.com) · Discord **ylnpf01**

外部部品には各ライセンスが適用されます。ゲームと DLC は各権利者に帰属し、付属しません。

## 主な機能

- 地図の移動・拡大縮小、列車追跡、ホームと鎖錠状態の表示、分岐器・信号機・対応踏切の操作。
- 目的地を選び、A* の進路を確認して設定します。逸脱時は再探索できます。信号のプリセット、自動判別、手入力に対応し、学習結果は PC 内に保存します。
- 試験版 CTC は列車位置と進路の占有を表示します。開発はメイン地図を優先します。

シミュレーション専用です。対応は路線や車両によって異なります。青信号でも進路の鎖錠は保証されません。自動テスト、連続青信号、進路設定は他の列車に影響するため、まず自由走行でお試しください。

## 使い方

1. ゲームを終了し、既存の UE4SS MOD を確認してから、インストーラーで WindowsNoEditor を含む TSW 6 または 7 のフォルダーを選びます。
2. 路線を読み込み、ゲーム PC で[地図](http://127.0.0.1:28761/)を開きます。デスクトップ版と併用できます。項目を選択後、余白を押すとパネルが閉じます。
3. 導入時に LAN 操作を有効にし、**局域网** でアドレスを確認します。ペアリング不要のため、信頼できる LAN 限定で使用してください。

### 遠隔指令

起動時に中継へ自動接続します。**远程调度** で LAN とは別に停止できます。**复制邀请** の使い切りリンクか **复制配对码** のコードを個別に送ります。

リンクを開くと申請が届きます。[ペアリング画面](https://trainsimworldpanel.ylnpf.cn/)でも名前と 12 桁のコードを入力できます。有効期限は 10 分です。双方の ID を照合し、45 秒以内に Windows で承認します。

同時に遠隔操作できるのは 1 人です。ローカルと LAN は併用可能です。**立即收回** では実行済みの操作は戻りません。**一路绿灯** などを確認してください。HTTPS 中継は IP、ゲーム情報、操作内容を読み取れます。

## ソースとビルド

[スクリプト](SignalDesk-Source/Scripts/) · [Web UI と A*](SignalDesk-Source/WebUI/) · [デスクトップ](SignalDesk-Source/Desk.cs) · [インストーラー](SignalDesk-Source/Setup.cs) · [検証](SignalDesk-Source/Bundle.cs) · [中継](relay/)

ソース ZIP は直接インストールできません。別途 SignalDesk-Dependencies.zip をルートに展開します。UE4SS、UEHelpers、組み込み Python 3.12、ライセンスを含みます。deps 全体が同梱されます。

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

Windows のプロジェクトルートで .NET Framework 4.x x64 C# コンパイラを使用します。毎回新しいリソース鍵と未署名の SignalDesk-Source/dist/SignalDesk-Setup.exe が生成されます。

```powershell
.\SignalDesk-Source\build.cmd
```

[Train Sim World 6 / 7 運行指令パネル](SignalDesk-Source/README.md) · [Node.js](relay/README.txt)

Node.js 20+ で node relay/server.cjs を実行してテストします。公開時はドメイン、証明書パス、接続先を変更し、管理ポートは非公開にしてください。

---

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
