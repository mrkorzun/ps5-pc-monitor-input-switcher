# Cambio de entrada del monitor entre PS5 y PC con Windows

[English](README.md) · [Русский](README.ru.md) · [Українська](README.uk.md) · **Español** · [العربية](README.ar.md) · [MIT](LICENSE)

¿Usas el mismo monitor para trabajar en el PC y jugar a la PS5? PS5 Switch cambia la entrada de vídeo desde el teclado o automáticamente cuando la consola aparece en la red.

## Compatibilidad

Sirven monitores de cualquier marca que permitan cambiar la entrada mediante DDC/CI. Para volver al PC, el monitor debe aceptar órdenes por DisplayPort mientras muestra la señal HDMI.

El programa controla el monitor principal de Windows. Mantén el PC encendido y sin suspender mientras juegas. Solo tienes que instalar el programa en el PC. Deja el teclado conectado a él. Si solo quieres usar atajos, sigue los pasos 1–3 y pasa a la instalación. Para el modo automático, completa también los pasos 4 y 5.

## Configuración inicial

### 1. Conecta los cables

Apaga los dispositivos y comprueba las etiquetas de los puertos.

~~~text
PC  (DP)       ── DisplayPort ──► monitor (DP IN)
PS5 (HDMI OUT) ── HDMI ─────────► monitor (HDMI 1)
~~~

Si ya usas DisplayPort para el PC, deja el cable conectado. Si tienes una tarjeta gráfica dedicada, usa su salida. Anota el número de la entrada HDMI de la consola. HDMI 2 puede requerir otro código en el programa. Si no dispones de DisplayPort, comprueba los puertos disponibles y si tu conexión admite DDC/CI antes de adaptar la configuración.

### 2. Comprueba las dos señales

1. Enciende los tres dispositivos. Busca el botón o la palanca de control debajo o detrás del monitor.
2. En **Entrada / Fuente (Input / Source)** elige **DisplayPort**. Deberías ver el escritorio de Windows.
3. Selecciona el HDMI de la consola. Si en lugar del menú de PS5 aparece «Sin señal», comprueba la alimentación, el número de entrada y los extremos del cable.
4. Activa **DDC/CI** en el menú del monitor, normalmente en **Sistema** u **Otros ajustes**. Esta función permite que el PC controle el monitor. Si no aparece, consulta el manual del modelo. Puede estar siempre activa.
5. Vuelve a DisplayPort con el botón del monitor. Recuerda cómo hacerlo por si fallan los atajos.

### 3. Elige la pantalla principal

Omite este paso si solo tienes un monitor. Haz clic derecho en el escritorio y elige **Configuración de pantalla → Identificar**. Selecciona el rectángulo con el número del monitor. En **Varias pantallas**, márcalo como pantalla principal si aún no lo es.

### 4. Conecta el PC y la PS5 a la red doméstica

- **Router.** Utiliza el mismo router. Puedes combinar Ethernet y wifi. Evita las redes de invitados que aíslan los dispositivos. No hace falta abrir puertos.
- **Windows.** Si la conexión por cable funciona, déjala como está. Si usas wifi, pulsa el icono de red junto al reloj, elige tu red, pulsa **Conectar** e introduce la contraseña.
- **PS5.** Cambia a HDMI. Con el mando, selecciona el engranaje de arriba a la derecha y abre **Red → Ajustes → Configurar conexión a Internet**. Elige tu wifi e introduce la contraseña o conecta el router al puerto LAN de la consola y elige la conexión por cable. [Guía de Sony](https://www.playstation.com/es-es/support/connectivity/internet-connect-playstation/)

### 5. Averigua la dirección de la PS5 y comprueba la conexión

1. En la PS5 abre **Ajustes → Red → Estado de conexión → Ver estado de conexión**. Anota la dirección IPv4 de tu consola, por ejemplo, `XXX.XXX.XXX.XXX`. Omite los campos DNS, puerta de enlace y MAC.
2. Deja encendida la PS5. Selecciona DisplayPort. En Windows pulsa **Win + R**, escribe `cmd` y pulsa **Intro**.
3. Escribe `ping XXX.XXX.XXX.XXX` sustituyendo el ejemplo por tu dirección y pulsa **Intro**. Si ves respuestas con tiempo y TTL, hay conexión. Si se agota el tiempo o el destino es inaccesible, revisa la dirección y la red. Los atajos funcionan sin red.

## Instalación

1. [Descarga el ZIP de GitHub](https://github.com/mrkorzun/ps5-pc-monitor-input-switcher/archive/refs/heads/main.zip) o utiliza el ZIP portátil si ya lo tienes.
2. Pulsa **Win + E**, abre Descargas, haz clic derecho en el ZIP y elige **Extraer todo**. Selecciona una carpeta permanente donde puedas guardar archivos, como Documentos, y pulsa **Extraer**.
3. Para la versión de GitHub, instala [AutoHotkey v2](https://www.autohotkey.com/) y haz doble clic en `AutoHotkey64.ahk`. Para la versión portátil de Windows de 64 bits, ejecuta `AutoHotkey64.exe` desde la carpeta extraída. Deja el archivo del script en esa misma carpeta.
4. Busca el icono del script junto al reloj. La primera ejecución añade un acceso directo al inicio de Windows.

## Atajos del teclado del PC

| Atajo | Acción |
| --- | --- |
| **Ctrl + Alt + P** | Mostrar la PS5 |
| **Ctrl + Alt + O** | Volver al PC (letra O) |
| **Esc** | Volver al PC si el script detecta la entrada de la PS5 |

Enciende la PS5 y prueba ambos sentidos antes de activar el modo automático.

## Cambio automático

El archivo `ps5_ip.example.txt` es una plantilla. El script solo lee `ps5_ip.txt`. En tu copia local sustituye el ejemplo `XXX.XXX.XXX.XXX` por la dirección IPv4 de tu PS5. No publiques esa copia ni el registro `log.txt`.

1. En el Explorador de archivos de Windows 11 elige **Ver → Mostrar → Extensiones de nombre de archivo**. En Windows 10 marca esa opción en la pestaña **Vista**.
2. En la carpeta del script selecciona `ps5_ip.example.txt` y pulsa **Ctrl + C** y después **Ctrl + V**. Selecciona la copia, pulsa **F2** y después **Ctrl + A**, escribe `ps5_ip.txt` y pulsa **Intro**. Comprueba que `.txt` solo aparezca una vez.
3. Abre la copia con el Bloc de notas. Pulsa **Ctrl + A**, escribe solo la dirección del paso 5 sin la palabra ping y guarda con **Ctrl + S**.
4. Haz clic derecho en el icono del script y selecciona **Reload Script**. Para usar solo los atajos, cambia el nombre de `ps5_ip.txt` y vuelve a cargar el script.

El PC envía un ping cada 3 segundos. La primera respuesta activa la entrada de la PS5. Si está activa, basta con perder una respuesta para volver al PC. Si vuelves al PC manualmente, el script espera a que la consola se desconecte y vuelva a aparecer en la red. La PS5 puede seguir respondiendo en modo de reposo.

## Solución de problemas

- **La entrada no cambia.** Comprueba DDC/CI, conecta el monitor directamente al PC y consulta `log.txt`. Puede contener tu dirección IP local.
- **Se selecciona otro puerto.** Al principio de `AutoHotkey64.ahk` están los códigos VCP `0x60` predeterminados, `CODE_PC := 15` (DisplayPort) y `CODE_PS5 := 17` (HDMI). Comprueba los valores de tu modelo, ajústalos si hace falta y selecciona **Reload Script**.
- **No puedes volver al PC.** Elige DisplayPort con el botón del monitor. Algunos modelos ignoran las órdenes de una entrada inactiva.

## Cerrar el programa y quitarlo del inicio

Selecciona **Exit** en el menú del icono. Pulsa **Win + R**, escribe `shell:startup` y elimina el acceso directo `PS5-PC switch.lnk`. Volverá a crearse al ejecutar el script manualmente. Si cambias la carpeta de sitio, elimina el acceso directo antiguo antes de iniciar el script desde la nueva ubicación.
