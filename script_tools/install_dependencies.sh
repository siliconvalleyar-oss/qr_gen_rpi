#!/bin/bash
set -euo pipefail

REQUIRED_TOOLS=(g++ make pkg-config)
QR_PACKAGES=(libqrencode-dev)

detect_pkg_manager() {
    if command -v apt-get &>/dev/null; then
        echo "apt-get"
    elif command -v dnf &>/dev/null; then
        echo "dnf"
    elif command -v yum &>/dev/null; then
        echo "yum"
    elif command -v pacman &>/dev/null; then
        echo "pacman"
    else
        echo ""
    fi
}

install_packages() {
    local pkg_manager="$1"
    local packages=("${@:2}")

    case "$pkg_manager" in
        apt-get)
            sudo apt-get update
            sudo apt-get install -y "${packages[@]}"
            ;;
        dnf)
            sudo dnf install -y "${packages[@]}"
            ;;
        yum)
            sudo yum install -y "${packages[@]}"
            ;;
        pacman)
            sudo pacman -Syu --noconfirm "${packages[@]}"
            ;;
        *)
            echo "Error: gestor de paquetes no soportado"
            return 1
            ;;
    esac
}

check_command() {
    if command -v "$1" &>/dev/null; then
        echo "  [OK] $1"
        return 0
    else
        echo "  [FALTA] $1"
        return 1
    fi
}

main() {
    echo "=== Instalador de herramientas para QR Generator ==="
    echo ""

    if [[ "$(uname -s)" != "Linux" ]]; then
        echo "Error: este script solo funciona en Linux"
        exit 1
    fi

    local pkg_manager
    pkg_manager=$(detect_pkg_manager)

    if [[ -z "$pkg_manager" ]]; then
        echo "Error: no se pudo detectar un gestor de paquetes compatible"
        echo "Sistemas soportados: Debian/Ubuntu/Raspberry Pi OS (apt), Fedora/RHEL (dnf/yum), Arch (pacman)"
        exit 1
    fi

    echo "Gestor de paquetes detectado: $pkg_manager"
    echo ""

    echo "Verificando herramientas básicas..."
    local missing_tools=()
    for tool in "${REQUIRED_TOOLS[@]}"; do
        if ! check_command "$tool"; then
            missing_tools+=("$tool")
        fi
    done
    echo ""

    if [[ ${#missing_tools[@]} -gt 0 ]]; then
        echo "Instalando herramientas faltantes: ${missing_tools[*]}"
        install_packages "$pkg_manager" "${missing_tools[@]}"
        echo ""
    fi

    echo "Verificando librería libqrencode..."
    local missing_libs=()
    if ! pkg-config --exists libqrencode 2>/dev/null; then
        missing_libs+=("${QR_PACKAGES[@]}")
    fi
    echo ""

    if [[ ${#missing_libs[@]} -gt 0 ]]; then
        echo "Instalando librerías faltantes: ${missing_libs[*]}"
        install_packages "$pkg_manager" "${missing_libs[@]}"
        echo ""
    fi

    echo "=== Verificación final ==="
    local all_ok=true
    for tool in "${REQUIRED_TOOLS[@]}"; do
        if ! check_command "$tool"; then
            all_ok=false
        fi
    done

    if pkg-config --exists libqrencode 2>/dev/null; then
        echo "  [OK] libqrencode"
    else
        echo "  [FALTA] libqrencode"
        all_ok=false
    fi
    echo ""

    if $all_ok; then
        echo "Todas las dependencias están instaladas correctamente."
        exit 0
    else
        echo "Error: algunas dependencias no se instalaron correctamente."
        exit 1
    fi
}

main
