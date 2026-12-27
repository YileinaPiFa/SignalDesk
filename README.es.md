# SignalDesk · Panel de control para Train Sim World 6 y 7

[English](README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · **Español** · [Português (Brasil)](README.pt-BR.md) · [Русский](README.ru.md)

**[▶ Ver la demostración en el juego · Bilibili](https://www.bilibili.com/video/BV1jFSGzvETS/)**

> **Gratuito. Prohibido el uso comercial. Si pagaste, solicita un reembolso y denuncia al vendedor.**
>
> **Se prohíbe volver a publicar este repositorio sin cambios, como espejo o archivo comprimido, en CSDN, Gitee, GitLab u otras plataformas públicas de código, descargas o contenidos, incluso gratis o con atribución. Comparte el enlace original.** [GitHub · YileinaPiFa/SignalDesk](https://github.com/YileinaPiFa/SignalDesk)

Con esta herramienta independiente de YLNPF Studio puedes conducir mientras otra persona controla las agujas y señales desde el móvil o el ordenador.

**v2.2 · 1122 · Windows x64**　[QQ 1819902558](https://qm.qq.com/q/wohYqRYG1G)

## Condiciones de uso

Solo para juego personal, estudio e investigación sin fines comerciales. La prohibición se aplica al código, recursos, programa y versiones modificadas o renombradas. Incluye reventa, acceso por pago o créditos, paquetes de pago y servicios remunerados de instalación, alojamiento, regulación y retransmisión.

Los componentes externos conservan sus licencias. El juego y los DLC pertenecen a sus titulares y no se incluyen.

## Funciones

- Desplaza y amplía el mapa, sigue el tren, consulta andenes y bloqueos y controla agujas, señales y pasos a nivel compatibles.
- Elige destino, revisa la ruta A* y confirma. Puedes recalcular si te desvías. Las señales admiten ajustes predefinidos, detección y entrada manual. El aprendizaje se guarda localmente.
- La vista CTC experimental muestra trenes y ocupación. El mapa principal tiene prioridad.

Solo simulación. La compatibilidad depende de la línea y del vehículo. El verde no garantiza el enclavamiento. Prueba primero en conducción libre, ya que las pruebas automáticas, la onda verde y las rutas pueden afectar a otros trenes.

## Inicio

1. Cierra el juego, revisa los mods UE4SS y selecciona en el instalador la carpeta de TSW 6 o 7 que contiene WindowsNoEditor.
2. Carga una línea y abre el [mapa local](http://127.0.0.1:28761/) junto al panel de escritorio. Selecciona un elemento y toca un espacio vacío para plegar el panel.
3. Activa la LAN al instalar. **局域网** muestra la dirección. No requiere vinculación, úsala solo en redes de confianza.

### Control remoto

La conexión automática al retransmisor se desactiva en **远程调度** sin afectar a la LAN. Comparte en privado el enlace de un uso con **复制邀请** o el código con **复制配对码**.

El enlace envía la solicitud. También puedes introducir un alias y el código de 12 dígitos en la [página de vinculación](https://trainsimworldpanel.ylnpf.cn/). Caduca en 10 minutos. Compara los identificadores y acepta en Windows en 45 segundos.

Solo un operador remoto simultáneo. El control local y LAN sigue activo. **立即收回** revoca el acceso sin deshacer órdenes. Revisa **一路绿灯**. El retransmisor HTTPS ve las IP, los datos del juego y las órdenes.

## Código y compilación

[Scripts](SignalDesk-Source/Scripts/) · [Interfaz web y A*](SignalDesk-Source/WebUI/) · [Escritorio](SignalDesk-Source/Desk.cs) · [Instalador](SignalDesk-Source/Setup.cs) · [Verificación](SignalDesk-Source/Bundle.cs) · [Retransmisor](relay/)

El ZIP de código no es un instalador. Extrae SignalDesk-Dependencies.zip en la raíz con UE4SS, UEHelpers, Python 3.12 integrado y licencias. Se incluye todo el contenido de deps.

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

Ejecuta desde la raíz en Windows con el compilador C# x64 de .NET Framework 4.x. Cada compilación genera una clave de recursos nueva y el archivo sin firma SignalDesk-Source/dist/SignalDesk-Setup.exe.

```powershell
.\SignalDesk-Source\build.cmd
```

[Panel de control para Train Sim World 6 y 7](SignalDesk-Source/README.md) · [Node.js](relay/README.txt)

Prueba con Node.js 20+ y node relay/server.cjs. Ajusta el dominio, rutas de certificados y dirección del cliente antes de publicar. Mantén privado el puerto de administración.
