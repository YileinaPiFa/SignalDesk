# SignalDesk · Train Sim World 6 et 7 (TSW6 / TSW7) · Mod de commande des signaux et aiguillages

[English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · **Français** · [Español](README.es.md) · [Português (Brasil)](README.pt-BR.md) · [Русский](README.ru.md)

**[▶ Voir la démo en jeu · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **[Licence](LICENSE.md) · [Autorisation commerciale](COMMERCIAL.md)**
>
> **La version officielle est gratuite. En cas de vente non autorisée, demandez un remboursement et signalez le vendeur.**
>
> **Ne republiez pas ce dépôt à l’identique, en miroir ou en archive sur CSDN, Gitee, GitLab ou toute autre plateforme publique de code, de téléchargement ou de publication, même gratuitement ou avec attribution. Partagez le lien original.** [GitHub · YileinaPiFa/SignalDesk](https://github.com/YileinaPiFa/SignalDesk)

Cet outil indépendant de YLNPF Studio permet à un ami de gérer les aiguillages et les signaux sur téléphone ou ordinateur pendant que vous conduisez.

**v2.2 · 1122 · Windows x64**　[QQ 1819902558](https://qm.qq.com/q/wohYqRYG1G)

## Licence

Les modifications privées non commerciales peuvent rester confidentielles. Toute distribution ou mise à disposition en réseau pour autrui exige la publication gratuite du code source complet correspondant du client et du serveur sous cette licence. Conservez le nom de l’auteur et le lien du dépôt original. Tout usage commercial exige un accord écrit préalable et, à code fermé, une dérogation explicite dans le contrat signé.

[Licence](LICENSE.md) · [Autorisation commerciale](COMMERCIAL.md) · [tsnbaka@Gmail.com](mailto:tsnbaka@Gmail.com) · Discord **ylnpf01**

Les composants tiers conservent leurs licences. Le jeu et les DLC appartiennent à leurs titulaires et sont exclus.

## Fonctions

- Déplacez et zoomez la carte, suivez le train, consultez les quais et les verrouillages, commandez les aiguillages, signaux et passages à niveau compatibles.
- Choisissez la destination, vérifiez l’itinéraire A* et confirmez. Un écart permet un nouveau calcul. Les signaux acceptent préréglages, détection et saisie manuelle. Les données apprises restent locales.
- La vue CTC expérimentale montre les trains et l’occupation des voies. La carte principale reste prioritaire.

Simulation uniquement. La compatibilité varie selon la ligne et le matériel. Un feu vert ne garantit pas le verrouillage. Essayez les tests automatiques, la vague verte et les itinéraires en conduite libre car ils peuvent affecter les autres trains.

## Premiers pas

1. Fermez le jeu, vérifiez les mods UE4SS et sélectionnez dans l’installateur le dossier TSW 6 ou 7 contenant WindowsNoEditor.
2. Chargez une ligne et ouvrez la [carte locale](http://127.0.0.1:28761/) avec le panneau de bureau. Sélectionnez un élément puis touchez un espace vide pour replier le panneau.
3. Activez le réseau local à l’installation. **局域网** affiche l’adresse. Aucun jumelage requis, utilisez un réseau de confiance.

### Commande à distance

La connexion automatique au relais se désactive sous **远程调度** indépendamment du réseau local. Envoyez en privé le lien unique via **复制邀请** ou le code via **复制配对码**.

Le lien envoie la demande. Sinon, saisissez un pseudo et le code à 12 chiffres sur la [page de jumelage](https://trainsimworldpanel.ylnpf.cn/). Validité de 10 minutes. Comparez les identifiants et acceptez sous Windows dans les 45 secondes.

Un seul opérateur distant à la fois. Les commandes locales et LAN restent actives. **立即收回** coupe l’accès sans annuler les commandes. Vérifiez **一路绿灯**. Le relais HTTPS voit les IP, les données de jeu et les commandes.

## Sources et compilation

[Scripts](SignalDesk-Source/Scripts/) · [Interface web et A*](SignalDesk-Source/WebUI/) · [Bureau](SignalDesk-Source/Desk.cs) · [Installateur](SignalDesk-Source/Setup.cs) · [Vérification](SignalDesk-Source/Bundle.cs) · [Relais](relay/)

Le ZIP source ne s’installe pas directement. Extrayez SignalDesk-Dependencies.zip à la racine avec UE4SS, UEHelpers, Python 3.12 embarqué et les licences. Tout le contenu de deps sera inclus.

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

Exécutez à la racine sous Windows avec le compilateur C# x64 de .NET Framework 4.x. Chaque compilation produit une nouvelle clé de ressources et le fichier non signé SignalDesk-Source/dist/SignalDesk-Setup.exe.

```powershell
.\SignalDesk-Source\build.cmd
```

[Poste d’aiguillage pour Train Sim World 6 et 7](SignalDesk-Source/README.md) · [Node.js](relay/README.txt)

Testez avec Node.js 20+ et node relay/server.cjs. Pour le déploiement, adaptez le domaine, les chemins des certificats et l’adresse du client. Gardez le port de gestion privé.

---

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
