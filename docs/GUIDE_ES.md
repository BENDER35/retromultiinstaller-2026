# Retro Multi Installer - Guia didactica

## Resumen
Retro Multi Installer es un instalador en Bash para emuladores retro, herramientas y utilidades del sistema en distribuciones de la familia Debian/Ubuntu.

## Punto de entrada
Ejecuta:
```bash
./retroinstaller.sh
```
`retroinstaller.sh` comprueba que `dialog` esta instalado y llama a `commonscripts/menugen.sh` para mostrar los menus.

## Estructura
- `menus/`: archivos de texto que definen cada menu.
- `installers/`: un script por software, con nombre `<clave>_installer.sh`.
- `commonscripts/`: scripts auxiliares compartidos.
- `shotcuts/`: entradas de escritorio, menus e iconos.
- `txtinfo/`: mensajes de exito tras la instalacion.
- `resources/`: iconos e imagenes.

## Menus
Cada linea tiene tres campos separados por espacios (la descripcion usa espacios no separables):
```
arquitectura clave Descripcion
```

## Instalacion de software
Al seleccionar una clave que no es menu, `retroinstaller.sh` crea `tmp/`, ejecuta `installers/<clave>_installer.sh` y luego `commonscripts/infogen.sh` muestra el resultado.

## Scripts comunes
- `instalator.sh`: instala paquetes APT.
- `gitinstaller.sh`: clona o actualiza un repositorio Git.
- `appimageinstaller.sh`: descarga e instala un AppImage.
- `makeopenchangetodir.sh`: crea y entra en un directorio.
- `createshortcuts.sh`: instala accesos directos.
- `infogen.sh`: muestra dialogos de exito o error.

## Anadir un instalador nuevo
1. Crear `installers/<clave>_installer.sh`.
2. Dar permisos de ejecucion.
3. Anadir una linea al menu correspondiente.
4. Opcionalmente anadir `txtinfo/<clave>.txt`.
5. Opcionalmente anadir accesos directos en `shotcuts/`.

## Menu update
Incluye autoinstall, compress, dvd, GParted, fonts, multiinstall, synaptic, debsums, flatpak, snap, updateos, updateown y readme.

## Fuentes
El submenu de fuentes instala Microsoft Core Fonts y Fira OpenType.

## Gestores de paquetes
- `debsums_installer.sh` instala debsums.
- `flatpak_installer.sh` instala Flatpak y anade Flathub.
- `snap_installer.sh` instala snapd cuando es necesario. Las distribuciones de Canonical suelen incluir snap por defecto.

## Release
Se proporcionan archivos ZIP y DEB.
