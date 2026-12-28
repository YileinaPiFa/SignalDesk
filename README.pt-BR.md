# SignalDesk · Train Sim World 6 e 7 (TSW6 / TSW7) · Mod de controle de sinais e desvios

[English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · **Português (Brasil)** · [Русский](README.ru.md)

**[▶ Assistir à demonstração no jogo · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **[Licença](LICENSE.md) · [Autorização comercial](COMMERCIAL.md)**
>
> **A versão oficial é gratuita. Em caso de venda não autorizada, peça reembolso e denuncie o vendedor.**
>
> **É proibido republicar este repositório sem alterações, inclusive como espelho ou arquivo compactado, no CSDN, Gitee, GitLab ou em outras plataformas públicas de código, downloads ou conteúdo, mesmo de graça ou com créditos. Compartilhe o link original.** [GitHub · YileinaPiFa/SignalDesk](https://github.com/YileinaPiFa/SignalDesk)

Com esta ferramenta independente do YLNPF Studio, você dirige enquanto outra pessoa controla os desvios e sinais pelo celular ou computador.

**v2.2 · 1122 · Windows x64**　[QQ 1819902558](https://qm.qq.com/q/wohYqRYG1G)

## Licença

Alterações pessoais sem fins comerciais podem permanecer privadas. Ao distribuir ou oferecer serviços de rede a terceiros, publique gratuitamente sob esta licença todo o código-fonte correspondente do cliente e do servidor. Preserve a autoria e o link original. O uso comercial exige autorização prévia por escrito e, com código fechado, uma exceção explícita no contrato assinado.

[Licença](LICENSE.md) · [Autorização comercial](COMMERCIAL.md) · [tsnbaka@Gmail.com](mailto:tsnbaka@Gmail.com) · Discord **ylnpf01**

Os componentes de terceiros mantêm suas licenças. O jogo e os DLCs pertencem aos respectivos titulares e não estão incluídos.

## Recursos

- Mova e amplie o mapa, acompanhe o trem, consulte plataformas e travas e opere desvios, sinais e passagens de nível compatíveis.
- Escolha o destino, confira a rota A* e confirme. É possível recalcular a rota em caso de desvio. Os sinais aceitam predefinições, detecção e entrada manual. Os dados aprendidos ficam no computador.
- A tela CTC experimental mostra trens e ocupação das vias. O mapa principal tem prioridade.

Somente para simulação. A compatibilidade varia conforme a linha e o veículo. Verde não garante o travamento da rota. Experimente primeiro no modo livre, pois testes automáticos, onda verde e rotas podem afetar outros trens.

## Primeiros passos

1. Feche o jogo, confira os mods UE4SS e selecione no instalador a pasta do TSW 6 ou 7 que contém WindowsNoEditor.
2. Carregue a linha e abra o [mapa local](http://127.0.0.1:28761/) junto com o painel do computador. Escolha um item e toque no espaço vazio para recolher o painel.
3. Ative a LAN na instalação. **局域网** mostra o endereço. Não exige pareamento, use somente em redes confiáveis.

### Controle remoto

A conexão automática ao retransmissor pode ser desativada em **远程调度** sem afetar a LAN. Envie em particular o link de uso único com **复制邀请** ou o código com **复制配对码**.

O link envia a solicitação. Outra opção é digitar o apelido e o código de 12 dígitos na [página de pareamento](https://trainsimworldpanel.ylnpf.cn/). Validade de 10 minutos. Compare os identificadores e aceite no Windows em até 45 segundos.

Um operador remoto por vez. Os controles locais e da LAN continuam ativos. **立即收回** revoga o acesso sem desfazer comandos. Confira **一路绿灯**. O retransmissor HTTPS vê IPs, dados do jogo e comandos.

## Código e compilação

[Scripts](SignalDesk-Source/Scripts/) · [Interface web e A*](SignalDesk-Source/WebUI/) · [Painel](SignalDesk-Source/Desk.cs) · [Instalador](SignalDesk-Source/Setup.cs) · [Verificação](SignalDesk-Source/Bundle.cs) · [Retransmissor](relay/)

O ZIP do código não é instalador. Extraia SignalDesk-Dependencies.zip na raiz com UE4SS, UEHelpers, Python 3.12 integrado e licenças. Todo o conteúdo de deps será incluído.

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

Execute na raiz no Windows com o compilador C# x64 do .NET Framework 4.x. Cada compilação gera uma nova chave de recursos e o arquivo sem assinatura SignalDesk-Source/dist/SignalDesk-Setup.exe.

```powershell
.\SignalDesk-Source\build.cmd
```

[Painel de controle para Train Sim World 6 e 7](SignalDesk-Source/README.md) · [Node.js](relay/README.txt)

Teste com Node.js 20+ e node relay/server.cjs. Ajuste domínio, caminhos dos certificados e endereço do cliente antes de publicar. Mantenha a porta de administração privada.

---

TSW 修改器 · 模拟火车世界修改器 · 模拟列车世界修改器 · TrainSimWorld · TSW 6 · TSW 7 · trainsimwordl
