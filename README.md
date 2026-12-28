# SignalDesk · Train Sim World 6 & 7 (TSW6 / TSW7) · Signal and switch control mod

**English** · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [Русский](README.ru.md)

**TSW 修改器 · 模拟火车世界 / 模拟列车世界** — Control signals, set switches and plan routes on a live map in Train Sim World.

**[▶ Watch the gameplay demo · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **[License](LICENSE.md) · [Commercial licensing](COMMERCIAL.md)**
>
> **The official release is free. If sold without authorization, request a refund and report the seller.**
>
> **Do not repost, mirror or upload an unchanged copy of this repository, including an archive, to CSDN, Gitee, GitLab or any other public code, download or publishing platform. This applies even if you give credit or charge nothing. Share the original GitHub link instead.** [GitHub · YileinaPiFa/SignalDesk](https://github.com/YileinaPiFa/SignalDesk)

SignalDesk is a third-party dispatch tool by YLNPF Studio. One person drives while a friend sets points and signals from a phone or another computer.

**v2.2 · 1122 · Windows x64**　[QQ 1819902558](https://qm.qq.com/q/wohYqRYG1G)

## License

Private noncommercial changes may stay private. Sharing copies or providing network access to others requires free public release of the complete corresponding client and server source under this license. Keep the author credit and original repository link. Commercial use requires prior written approval. Closed commercial use also requires an explicit source disclosure exception in the signed agreement.

[License](LICENSE.md) · [Commercial licensing](COMMERCIAL.md) · [tsnbaka@Gmail.com](mailto:tsnbaka@Gmail.com) · Discord **ylnpf01**

Third-party components retain their own licenses. The game and DLC belong to their respective owners and are not included.

## Features

- Pan and zoom the map, follow your train, view platforms on supported routes, check point locks and operate points, signals and supported level crossings.
- Select a destination, preview the A* route and confirm before applying it. The map can detect deviations and replan. Signal presets, automatic detection and manual input are supported. Learned settings stay on the game PC.
- The experimental CTC view shows vehicle positions and route occupancy where available. Development focuses on the main map.

For simulation only. Support varies by route and vehicle. A green signal does not confirm route locking. Automatic signal tests, green-wave mode and route setting can affect other trains. Try them in Free Roam first.

## Getting started

1. Close the game. Run the installer and select the TSW 6 or 7 folder containing `WindowsNoEditor`. Check for existing UE4SS mods before installing.
2. Load a route and open the [local map](http://127.0.0.1:28761/) on the game PC. The desktop panel can run alongside it. Select a marker or list item, then tap empty space to collapse the controls.
3. For phone access, enable LAN control in the installer and select **局域网** on the game PC to see the address. LAN access requires no pairing. Use it only on trusted networks.

### Invite a remote dispatcher

The client contacts the relay at startup by default. You can disable this under **远程调度** on the game PC. Remote dispatch works independently of LAN access. Use **复制邀请** to privately share a single-use link or **复制配对码** to copy just the code.

Opening the link requests control automatically. Alternatively, enter a nickname and the 12-digit code on the [pairing page](https://trainsimworldpanel.ylnpf.cn/). Codes expire after 10 minutes. Compare the identifiers on both screens and approve the Windows prompt within 45 seconds.

One remote dispatcher can connect at a time. Local and LAN controls remain available. **立即收回** revokes access but does not undo commands. Check ongoing modes such as **一路绿灯**. The HTTPS relay can see IP addresses, game data and commands.

## Source and build

[Game scripts](SignalDesk-Source/Scripts/) · [Web UI and A*](SignalDesk-Source/WebUI/) · [Desktop panel](SignalDesk-Source/Desk.cs) · [Installer](SignalDesk-Source/Setup.cs) · [Bundle verification](SignalDesk-Source/Bundle.cs) · [Relay](relay/)

The GitHub source ZIP is not an installer. Extract the separate `SignalDesk-Dependencies.zip` at the repository root. It contains UE4SS, UEHelpers, embedded Python 3.12 and license files. Everything under `deps` is packaged, so keep personal files out.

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

Run the following command from the repository root on Windows with the 64-bit .NET Framework 4.x C# compiler. The build generates a fresh resource encryption key and writes an unsigned installer to `SignalDesk-Source/dist/SignalDesk-Setup.exe`.

```powershell
.\SignalDesk-Source\build.cmd
```

[Dispatch panel for Train Sim World 6 and 7](SignalDesk-Source/README.md) · [Node.js](relay/README.txt)

For a local relay test, run `node relay/server.cjs` with Node.js 20 or later. For public deployment, update the domain, certificate paths and client endpoint. Keep the game PC’s management port private.

---

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
