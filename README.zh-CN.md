# SignalDesk · 模拟火车世界修改器 · Train Sim World 6 / 7（TSW6 / TSW7）

[English](README.md) · **简体中文** · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [Русский](README.ru.md)

**TSW 道岔与信号灯修改器**，支持《模拟列车世界》全线地图、A* 进路规划和远程调度。

**[▶ 观看实机演示 · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **[项目许可](LICENSE.md) · [商业授权申请](COMMERCIAL.md)**
>
> **官方原版完全免费。若遇未经授权的倒卖，请退款并举报。** [官方 QQ 群 1819902558](https://qm.qq.com/q/wohYqRYG1G)
>
> **禁止将本仓库原样搬运、镜像或打包上传至 CSDN、Gitee、GitLab 等其他公开代码托管、资源下载或内容发布平台，即使免费或注明出处也不允许。** 分享项目请直接引用 [GitHub 原仓库](https://github.com/YileinaPiFa/SignalDesk)。

SignalDesk 是 YLNPF Studio 为《模拟列车世界》Train Sim World 6 / 7 制作的第三方调度工具。司机可以在电脑上驾驶，朋友可以在另一台电脑或手机上查看线路、排列进路、操作道岔和信号。

当前版本为 **v2.2（内部版本 1122）**，游戏端支持 Windows x64。

## 项目许可

允许非商业修改和二次开发，仅供本人使用可不公开源码。向他人分发或提供网络服务时，必须按本许可免费公开完整对应的客户端及服务端源码，保留作者署名和原仓库链接。商用须事先获得书面授权。闭源商用须在签署的协议中同时明确商用许可和源码公开豁免。

[项目许可](LICENSE.md) · [商业授权申请](COMMERCIAL.md) · [tsnbaka@Gmail.com](mailto:tsnbaka@Gmail.com) · Discord **ylnpf01**

第三方组件、游戏及 DLC 的权利归各自权利人所有。第三方组件适用各自的许可条款。本仓库不包含游戏本体或 DLC。

## 主要功能

| 功能 | 用法 |
| --- | --- |
| 线路地图 | 查看轨道、信号、道岔和部分线路的站台，支持拖动、缩放和跟随列车。 |
| 设备操作 | 查看岔位和锁闭状态，切换道岔、信号灯和支持的平交道口。 |
| A* 进路规划 | 在地图上选择终点，先预览路线，再确认执行。支持偏离提示和重新规划。 |
| 信号适配 | 支持预设参数、自动识别和手动输入，学习结果保存在游戏电脑上。 |
| 多端协作 | 可通过桌面面板、本机浏览器、局域网设备或远程邀请操作地图。 |
| CTC 试验页面 | 查看车辆位置和进路占用等信息。当前以原版地图为主要维护对象。 |

不同线路和车型的支持程度会有差异。灯色变化不能证明游戏已锁闭进路。自动试切、一路绿灯和进路办理可能影响其他车辆，建议先在自由驾驶中测试。仅供模拟游戏使用。

## 快速开始

1. 退出游戏，运行安装器，选择包含 `WindowsNoEditor` 的 TSW6 或 TSW7 游戏目录。已有 UE4SS 时请先检查冲突，避免覆盖其他模组。
2. 启动游戏并进入线路，在游戏电脑上打开 [本机地图](http://127.0.0.1:28761/)。桌面面板也可以同时使用。
3. 点击地图标记或从列表选择设备。轻点地图空白处收起操作面板。
4. 需要用手机操作时，在安装器中启用局域网控制，然后在本机页面点击「局域网」查看地址。局域网访问无需配对，请仅在可信网络中开启。

### 邀请朋友远程调度

游戏启动后，客户端默认连接中继服务获取配对码。可在本机「远程调度」中关闭，远程功能无需开启局域网控制。

- **司机**打开「远程调度」，选择「复制邀请」或「复制配对码」。邀请链接中包含一次性配对码，请私下发送。
- **调度员**打开邀请链接即可发出申请，或访问 [远程调度平台](https://trainsimworldpanel.ylnpf.cn/) 手动输入 12 位配对码和昵称。
- **司机**核对双方显示的标识，在游戏电脑的弹窗中批准。配对码有效期为 10 分钟，申请超过 45 秒未批准即失效。

同一游戏电脑一次允许一名远程调度员，本机及已启用的局域网设备仍可操作。点击「立即收回」可结束授权。已经执行的操作不会自动撤销，请同时检查「一路绿灯」等持续功能。远程通信通过 HTTPS 中继，服务端能看到连接 IP、传输的游戏状态和调度指令。

## 源码与构建

| 目录或文件 | 内容 |
| --- | --- |
| [Scripts](SignalDesk-Source/Scripts/) | UE4SS 入口、游戏状态读取、信号和道岔控制 |
| [WebUI](SignalDesk-Source/WebUI/) | 本地服务、远程客户端、完整地图、A*、驾驶页面及 CTC |
| [Desk.cs](SignalDesk-Source/Desk.cs) | Windows 桌面面板 |
| [Setup.cs](SignalDesk-Source/Setup.cs) 和 [Bundle.cs](SignalDesk-Source/Bundle.cs) | 安装、卸载、资源打包与校验 |
| [relay](relay/) | 远程配对网页、调度地图、Node.js 中继服务和部署配置 |

### 构建 Windows 安装器

本仓库包含项目源码。构建还需单独准备对应的 `SignalDesk-Dependencies.zip`，其中包括 UE4SS、UEHelpers、Python 3.12 嵌入式运行库及许可文件。**仅下载 GitHub 源码 ZIP 不能直接安装。**

将依赖解压到仓库根目录，保持以下结构。构建会打包整个 `deps` 目录，请勿放入个人配置或其他无关文件。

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

在装有 .NET Framework 4.x 64 位 C# 编译器的 Windows 电脑上，从仓库根目录运行以下命令。

```powershell
.\SignalDesk-Source\build.cmd
```

输出为 `SignalDesk-Source\dist\SignalDesk-Setup.exe`。本地构建会生成新的资源加密密钥，默认不签名。更多细节见 [客户端说明](SignalDesk-Source/README.md)。

### 自行部署中继

使用 Node.js 20 或更高版本，在仓库根目录运行 `node relay/server.cjs` 可启动本地测试服务。公网部署请先阅读 [服务端说明](relay/README.txt)，替换示例中的域名、证书路径和客户端服务地址。请勿公开游戏电脑的本地管理端口。

---

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
