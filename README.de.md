# SignalDesk · Train Sim World 6 & 7 (TSW6 / TSW7) · Stellwerk-Mod für Signale und Weichen

[English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · **Deutsch** · [Français](README.fr.md) · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [Русский](README.ru.md)

**[▶ Demo im Spiel ansehen · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **[Lizenz](LICENSE.md) · [Kommerzielle Lizenz beantragen](COMMERCIAL.md)**
>
> **Die offizielle Version ist kostenlos. Bei unbefugtem Verkauf bitte eine Erstattung verlangen und den Verkäufer melden.**
>
> **Unveränderte Kopien, Spiegel und Archive dieses Repositorys dürfen auch kostenlos und mit Quellenangabe nicht auf CSDN, Gitee, GitLab oder anderen öffentlichen Code-, Download- oder Publikationsplattformen veröffentlicht werden. Bitte den Originallink teilen.** [GitHub · YileinaPiFa/SignalDesk](https://github.com/YileinaPiFa/SignalDesk)

Mit diesem inoffiziellen Werkzeug von YLNPF Studio fährt eine Person, während eine andere am Handy oder PC Weichen und Signale stellt.

**v2.2 · 1122 · Windows x64**　[QQ 1819902558](https://qm.qq.com/q/wohYqRYG1G)

## Lizenz

Private, nicht kommerzielle Änderungen dürfen unveröffentlicht bleiben. Bei Weitergabe oder Netzwerkdiensten für andere ist der vollständige entsprechende Client- und Serverquellcode unter dieser Lizenz kostenlos zu veröffentlichen. Urheber und Originallink beibehalten. Kommerzielle Nutzung erfordert vorherige schriftliche Zustimmung, bei geschlossenem Code zusätzlich eine ausdrückliche Ausnahme im unterzeichneten Vertrag.

[Lizenz](LICENSE.md) · [Kommerzielle Lizenz beantragen](COMMERCIAL.md) · [tsnbaka@Gmail.com](mailto:tsnbaka@Gmail.com) · Discord **ylnpf01**

Für Drittkomponenten gelten eigene Lizenzen. Spiel und DLC gehören ihren Rechteinhabern und sind nicht enthalten.

## Funktionen

- Karte verschieben und zoomen, Zug verfolgen, Bahnsteige und Weichensperren anzeigen, Weichen, Signale und unterstützte Bahnübergänge bedienen.
- Ziel wählen, A*-Fahrweg prüfen und bestätigen. Bei Abweichungen neu planen. Signalwerte per Vorgabe, Erkennung oder Eingabe setzen. Lerndaten bleiben lokal.
- Die experimentelle CTC-Ansicht zeigt Zugpositionen und Belegungen. Die Hauptkarte hat Vorrang.

Nur für die Simulation. Unterstützung variiert je nach Strecke und Fahrzeug. Grün garantiert keine Fahrstraßenfestlegung. Automatische Tests, grüne Welle und Fahrstraßen können andere Züge beeinflussen. Zuerst im freien Spiel testen.

## Einstieg

1. Spiel schließen, UE4SS-Mods prüfen und im Installer den TSW-6- oder TSW-7-Ordner mit WindowsNoEditor wählen.
2. Strecke laden und die [lokale Karte](http://127.0.0.1:28761/) neben dem Desktopfenster öffnen. Eintrag wählen und zum Einklappen auf eine freie Stelle tippen.
3. LAN-Steuerung bei der Installation aktivieren. **局域网** zeigt die Adresse. Ohne Kopplung nur in vertrauten Netzen nutzen.

### Fernsteuerung

Die automatische Relay-Verbindung lässt sich unter **远程调度** unabhängig vom LAN abschalten. Einmallink über **复制邀请** oder Code über **复制配对码** privat teilen.

Der Link sendet die Anfrage direkt. Alternativ Namen und 12-stelligen Code auf der [Kopplungsseite](https://trainsimworldpanel.ylnpf.cn/) eingeben. Gültigkeit 10 Minuten. Kennungen vergleichen und in Windows binnen 45 Sekunden zustimmen.

Ein externer Nutzer gleichzeitig, lokale und LAN-Steuerung bleiben aktiv. **立即收回** beendet den Zugriff, macht Befehle aber nicht rückgängig. **一路绿灯** prüfen. Das HTTPS-Relay sieht IP-Adressen, Spieldaten und Befehle.

## Quellcode und Build

[Skripte](SignalDesk-Source/Scripts/) · [Weboberfläche und A*](SignalDesk-Source/WebUI/) · [Desktop](SignalDesk-Source/Desk.cs) · [Installer](SignalDesk-Source/Setup.cs) · [Paketprüfung](SignalDesk-Source/Bundle.cs) · [Relay](relay/)

Das Quellarchiv ist kein Installer. SignalDesk-Dependencies.zip mit UE4SS, UEHelpers, eingebettetem Python 3.12 und Lizenzen im Projektstamm entpacken. Alles in deps wird eingebunden.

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

Im Projektstamm unter Windows mit dem x64-C#-Compiler für .NET Framework 4.x ausführen. Jeder Build erzeugt einen neuen Ressourcenschlüssel und die unsignierte Datei SignalDesk-Source/dist/SignalDesk-Setup.exe.

```powershell
.\SignalDesk-Source\build.cmd
```

[Stellpult für Train Sim World 6 und 7](SignalDesk-Source/README.md) · [Node.js](relay/README.txt)

Lokal mit Node.js 20+ und node relay/server.cjs testen. Für den Betrieb Domain, Zertifikatspfade und Clientadresse anpassen. Verwaltungsport privat halten.

---

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
