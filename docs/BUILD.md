# Compilación

Guía para compilar `qr_gen_rpi` desde el código fuente en Raspberry Pi y PC Linux.

---

## Requisitos

- Dependencias instaladas (ver [INSTALL.md](./INSTALL.md))
- Estándar C++17 compatible

---

## Compilación manual

```bash
g++ -std=c++17 src/main.cc -o bin/generate_qr_code -lqrencode
```

### Flags recomendados

Para producción en Raspberry Pi:

```bash
g++ -std=c++17 -O2 -Wall -Wextra src/main.cc -o bin/generate_qr_code -lqrencode
```

- `-O2` — Optimización para velocidad y tamaño
- `-Wall -Wextra` — Warnings adicionales del compilador

---

## Compilación con script

```bash
bash script_tools/compile.sh
```

El binario se genera en `bin/generate_qr_code`.

---

## Compilación cruzada (opcional)

Para compilar en PC Linux para Raspberry Pi ARM:

```bash
# Instalar toolchain
sudo apt-get install -y g++-arm-linux-gnueabihf

# Compilar
arm-linux-gnueabihf-g++ -std=c++17 src/main.cc -o bin/generate_qr_code_arm -lqrencode
```

---

## Limpieza

```bash
rm -f bin/generate_qr_code
rm -f src/*.o
```

---

## Verificación

Después de compilar:

```bash
./bin/generate_qr_code
```

Si el programa muestra un código QR en consola, la compilación fue exitosa.
