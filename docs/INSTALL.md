# Instalación

Esta guía cubre la instalación de todas las dependencias necesarias para compilar y ejecutar `qr_gen_rpi` en Raspberry Pi y PC Linux.

---

## Requisitos previos

- Sistema operativo Linux (Debian/Ubuntu/Raspberry Pi OS, Fedora/RHEL, Arch)
- Conexión a internet
- Permisos de superusuario (`sudo`)

---

## Instalación automática (recomendada)

```bash
bash script_tools/install_dependencies.sh
```

Este script detecta automáticamente el gestor de paquetes del sistema y instala:

- `g++` — Compilador C++17
- `make` — Herramienta de construcción
- `pkg-config` — Utilidad para detectar librerías
- `libqrencode-dev` — Librería de generación de códigos QR

---

## Instalación manual

### Debian / Ubuntu / Raspberry Pi OS

```bash
sudo apt-get update
sudo apt-get install -y g++ make pkg-config libqrencode-dev
```

### Fedora / RHEL

```bash
sudo dnf install -y gcc-c++ make pkg-config libqrencode-devel
```

### Arch Linux

```bash
sudo pacman -Syu --noconfirm base-devel pkg-config libqrencode
```

### openSUSE

```bash
sudo zypper install -y gcc-c++ make pkg-config libqrencode-devel
```

---

## Verificación

Para confirmar que todas las dependencias están instaladas correctamente:

```bash
# Verificar compilador
g++ --version

# Verificar librería libqrencode
pkg-config --modversion libqrencode
```

Ambos comandos deben mostrar la versión instalada sin errores.

---

## Solución de problemas

### `pkg-config` no encuentra `libqrencode`

En sistemas de 64 bits, asegúrate de que el archivo `.pc` esté en el path:

```bash
export PKG_CONFIG_PATH=/usr/lib/x86_64-linux-gnu/pkgconfig:$PKG_CONFIG_PATH
```

En Raspberry Pi OS de 32 bits:

```bash
export PKG_CONFIG_PATH=/usr/lib/arm-linux-gnueabihf/pkgconfig:$PKG_CONFIG_PATH
```

### Error de compilación: `qrencode.h: No such file or directory`

La librería de desarrollo no está instalada. Reinstala `libqrencode-dev` según tu distribución.
