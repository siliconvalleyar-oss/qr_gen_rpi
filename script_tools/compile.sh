#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
SRC_DIR="$PROJECT_DIR/src"
BIN_DIR="$PROJECT_DIR/bin"
OUTPUT="$BIN_DIR/generate_qr_code"

mkdir -p "$BIN_DIR"

g++ -std=c++17 "$SRC_DIR/main.cc" -o "$OUTPUT" -lqrencode

echo "Compilado exitosamente: $OUTPUT"
