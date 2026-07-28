# Contribución

Guía para contribuir al proyecto `qr_gen_rpi`.

---

## Cómo contribuir

1. Haz un fork del repositorio
2. Crea una rama para tu funcionalidad: `git checkout -b feature/mi-funcionalidad`
3. Realiza los cambios y asegúrate de compilar sin errores
4. Envía un Pull Request con una descripción clara de los cambios

---

## Estándares de código

- **Lenguaje:** C++17
- **Formato:** Usa espacios en lugar de tabs, indentación de 4 espacios
- **Nombres:** camelCase para variables/funciones, PascalCase para clases/structs
- **Comentarios:** En español, explicando el "por qué", no el "qué"
- **Warnings:** El código debe compilar sin warnings con `-Wall -Wextra`

---

## Pruebas

Antes de enviar un PR:

```bash
# Compilar con warnings
g++ -std=c++17 -Wall -Wextra -pedantic src/main.cc -o bin/generate_qr_code -lqrencode

# Ejecutar
./bin/generate_qr_code
```

---

## Reportar bugs

Abrir un issue con:

- Descripción del problema
- Pasos para reproducirlo
- Entorno (Raspberry Pi model, OS version, etc.)
- Salida del programa si aplica
