# SM64 Coop Deluxe — Android 32-bit (ARMv7) · Unofficial port

> **Unofficial community port.** Not affiliated with or endorsed by the sm64coopdx team or by Nintendo.
> This repository and its releases contain **no ROM and no Nintendo assets**. You must provide your own legally obtained Super Mario 64 (US) ROM.

English · [Versión en español](#versión-en-español)

## What is this?
A build of sm64coopdx 1.5.1 for 32-bit ARM Android devices (`armeabi-v7a`), based on the Android branch of
[ManIsCat2/sm64coopdx](https://github.com/ManIsCat2/sm64coopdx). It exists for devices whose Android system
is 32-bit only (many low-end phones are, even with a 64-bit CPU).

## Requirements
- Android 7.0+ (API 24), 32-bit ARM. If your device supports 64-bit apps, use the official build instead.
- OpenGL ES 3.0
- Your own ROM: **Super Mario 64 (U) [!]**, exactly 8 MB, MD5 `20b854b239203baf6c961b850a4a51a2`. Other regions, hacks and ZIP files are rejected.

## Install
1. Download the APK from **Releases** and check it against the `.sha256` file.
2. Allow installing apps from unknown sources, install and open the app.
3. Provide the ROM (see below).

## Game folder
- **With storage permission:** `/storage/emulated/0/com.maniscat2.sm64coopdx32bits/`
- **Permission denied:** `Android/data/com.maniscat2.sm64coopdx32bits/files/` (needs no permission)

Mods, DynOS packs, logs and `legacy_upload.txt` live in that folder. The ROM and the settings file `sm64config.txt` live in its `user/` subfolder.
Test builds use the package name without the `32bits` suffix, so their folder is named accordingly. The "No rom" screen always shows the exact path.

## Providing the ROM
- **Copy it by hand (most reliable):** put the ROM in the `user/` subfolder using any file manager. It can have any name and be `.z64`, `.v64` or `.n64` (it is converted automatically). While the "No rom" screen is shown the folder is checked every second, so you don't need to restart the app.
- **File picker:** tap the screen on the "No rom" screen to open it. On some devices the picker never returns the file; if that happens use the manual copy.
- Each rejected file is logged once in `game_log.txt` with a line starting with `ROM:` that says why (wrong size, wrong MD5, unknown header, not a ROM).

## Multiplayer
Tested against the official 1.5.1 client over CoopNet and direct connection. Versions must match.

## Features added by this build
- **Render Scale** (Options → Display): 100% / 75% / 60% / **Auto**. Lower values render fewer pixels, which helps GPU-bound scenes such as water. **Auto** (adaptive quality) lowers the scale when the game falls behind and raises it again carefully when there is headroom; each change is logged as `CALIDAD adaptativa` in `game_log.txt`. It only lowers resolution, so it cannot help if the CPU is the bottleneck.
- **Interface size** defaults to x0.75 on Android so every option fits on screen (change it in Options → Display).
- **Faster vertex upload:** a persistent mapped buffer with GPU fences; falls back automatically (see `legacy_upload.txt` below).
- Draw distance and touch joystick tuned for phones.

## Known limitations
- Tested on few devices (Redmi 9A, Android 10, PowerVR GE8320): typically 45–60 FPS, with a short dip when entering a world.
- The built-in update checker is disabled.
- NEON and ARM-mode compiler options are off on purpose: no visible difference on the test device, and the APK stays compatible with more phones.
- This is a beta: expect bugs.

## Troubleshooting
- **The game asks for the ROM again and again:** copy the ROM by hand (see above) and read the `ROM:` lines in `game_log.txt`.
- **Graphical glitches (flicker, broken geometry):** create an empty `legacy_upload.txt` in the game folder and restart. Please report your device and GPU in an issue.
- **Wrong image or inaccessible menu after changing Render Scale:** edit `sm64config.txt` in the `user/` subfolder and set `render_scale 0`, then restart.
- **Game closes:** attach `crash_native.txt` (and `game_log.txt`) from the game folder when opening an issue.

## Reporting bugs
Use the **Bug report** issue template: device model, Android version, GPU, FPS, Render Scale setting, the build you installed, and the logs. If the game cannot create its folder on a first run, logs may be in `Android/data/com.maniscat2.sm64coopdx32bits/files/` or in the root of internal storage.

## What differs from upstream
32-bit build configuration and libraries; sound data converted to 32-bit layout (`tools/convert_sound_32.py`);
8-byte alignment in the memory pools; CoopNet wire-format fix (`hash` field is now 64-bit on all platforms);
native crash log; update checker removed. The Android-specific changes live as ordered patches in [`patches/`](patches/LEEME.md)
and are applied by `patches/aplicar.sh` during the build.

## Credits and licenses
- sm64coopdx — coop-deluxe and contributors · Android fork — ManIsCat2 · original Android port — VDavid003
- Libraries: SDL2, Lua, libjuice, miniaudio, CoopNet (AGPL-3.0).
- The corresponding source code for each release is this repository at the release tag.

---

# Versión en español

> **Port comunitario no oficial.** Sin relación con el equipo de sm64coopdx ni con Nintendo. No incluye ROM ni
> recursos de Nintendo: necesitas tu propia ROM de Super Mario 64 (US) obtenida legalmente.

## ¿Qué es?
Una compilación de sm64coopdx 1.5.1 para Android de 32 bits (`armeabi-v7a`), basada en la rama Android de
[ManIsCat2/sm64coopdx](https://github.com/ManIsCat2/sm64coopdx). Sirve para teléfonos cuyo sistema Android es solo de 32 bits
(muchos de gama baja, aunque su procesador sea de 64 bits).

## Requisitos
- Android 7.0+ (API 24), ARM de 32 bits. Si tu teléfono admite apps de 64 bits, usa la versión oficial.
- OpenGL ES 3.0
- Tu propia ROM: **Super Mario 64 (U) [!]**, de exactamente 8 MB, MD5 `20b854b239203baf6c961b850a4a51a2`. Se rechazan otras regiones, hacks y archivos ZIP.

## Instalación
1. Descarga el APK de **Releases** y verifica la suma SHA-256 con el archivo `.sha256`.
2. Permite instalar apps de orígenes desconocidos, instala y abre la app.
3. Pon la ROM (ver abajo).

## Carpeta del juego
- **Con permiso de almacenamiento:** `/storage/emulated/0/com.maniscat2.sm64coopdx32bits/`
- **Si niegas el permiso:** `Android/data/com.maniscat2.sm64coopdx32bits/files/` (no necesita permiso)

Los mods, los packs DynOS, los logs y `legacy_upload.txt` están en esa carpeta. La ROM y el archivo de ajustes `sm64config.txt` están en su subcarpeta `user/`.
Las versiones de prueba usan el nombre del paquete sin `32bits`, y su carpeta se llama igual. La pantalla "No rom" siempre muestra la ruta exacta.

## Cómo poner la ROM
- **Copiarla a mano (lo más fiable):** pon la ROM en la subcarpeta `user/` con cualquier explorador de archivos. Puede tener cualquier nombre y ser `.z64`, `.v64` o `.n64` (se convierte sola). Mientras se muestra la pantalla "No rom" la carpeta se revisa cada segundo, así que no hace falta reiniciar la app.
- **Selector de archivos:** toca la pantalla en "No rom" para abrirlo. En algunos teléfonos el selector nunca devuelve el archivo; si pasa, copia la ROM a mano.
- Cada archivo rechazado queda registrado una vez en `game_log.txt` con una línea que empieza por `ROM:` y explica el motivo (tamaño, MD5, cabecera desconocida, no es una ROM).

## Multijugador
Probado contra el cliente oficial 1.5.1 por CoopNet y conexión directa. Las versiones deben coincidir.

## Funciones añadidas en esta compilación
- **Escala de renderizado** (Opciones → Pantalla): 100% / 75% / 60% / **Auto**. Con valores menores se dibujan menos píxeles, lo que ayuda en escenas limitadas por la GPU, como el agua. **Auto** (calidad adaptativa) baja la escala cuando el juego se atrasa y la sube con cuidado cuando hay margen; cada cambio queda en `game_log.txt` como `CALIDAD adaptativa`. Solo baja la resolución, así que no ayuda si el cuello de botella es la CPU.
- **Tamaño de la interfaz** x0.75 por defecto en Android para que quepan todas las opciones (se cambia en Opciones → Pantalla).
- **Subida de vértices más rápida:** buffer persistente con vallas de GPU; si falla, vuelve solo al modo clásico (ver `legacy_upload.txt` abajo).
- Distancia de dibujado y joystick táctil ajustados para teléfonos.

## Limitaciones conocidas
- Probado en pocos dispositivos (Redmi 9A, Android 10, PowerVR GE8320): normalmente 45–60 FPS, con una caída breve al entrar a un mundo.
- El buscador de actualizaciones integrado está desactivado.
- Las opciones NEON y modo ARM del compilador están desactivadas a propósito: no hubo diferencia visible en el teléfono de pruebas y así el APK es compatible con más teléfonos.
- Es una beta: habrá errores.

## Solución de problemas
- **El juego pide la ROM una y otra vez:** copia la ROM a mano (ver arriba) y lee las líneas `ROM:` de `game_log.txt`.
- **Fallos gráficos (parpadeos, geometría rota):** crea un archivo vacío `legacy_upload.txt` en la carpeta del juego y reinicia. Cuéntanos tu modelo y GPU en un issue.
- **Imagen incorrecta o menú inaccesible tras cambiar la escala de renderizado:** edita `sm64config.txt` en la subcarpeta `user/`, pon `render_scale 0` y reinicia.
- **El juego se cierra:** adjunta `crash_native.txt` (y `game_log.txt`) de la carpeta del juego al abrir un issue.

## Reportar errores
Usa la plantilla **Bug report**: modelo del teléfono, versión de Android, GPU, FPS, escala de renderizado, la compilación instalada y los logs. Si el juego no puede crear su carpeta en la primera ejecución, los logs pueden estar en `Android/data/com.maniscat2.sm64coopdx32bits/files/` o en la raíz del almacenamiento interno.
