# Uso

Guía de uso del generador de códigos QR WiFi para Raspberry Pi.

---

## Ejecución

```bash
./bin/generate_qr_code
```

El programa imprime el código QR en la consola mediante caracteres Unicode.

---

## Configuración de red WiFi

Editar `src/main.cc` y modificar la función `default_wifi_config()`:

```cpp
WifiConfig default_wifi_config() {
    return {"MiRedWiFi", "MiContraseña123", "WPA"};
}
```

### Parámetros

- `ssid` — Nombre de la red WiFi
- `password` — Contraseña de la red
- `auth` — Tipo de autenticación:
  - `WPA` — WPA/WPA2/WPA3 (más común)
  - `WEP` — WEP (obsoleto, no recomendado)
  - `nopass` — Red abierta (sin contraseña)

### Red abierta

```cpp
WifiConfig default_wifi_config() {
    return {"MiRedAbierta", "", "nopass"};
}
```

---

## Formato de salida

El código QR se genera en formato de texto para consola:

- `██` — Módulo oscuro (datos)
- `  ` — Módulo claro (fondo)

Para escanear el código QR, usar la cámara del teléfono o una app de escaneo QR.

---

## Escaneo desde móvil

1. Abrir la app de cámara del teléfono (iOS/Android)
2. Apuntar al código QR en la consola
3. El sistema detectará automáticamente la red WiFi
4. Confirmar la conexión

> **Nota:** Asegúrate de que la consola tenga buena iluminación y contraste para un escaneo correcto.

---

## Limitaciones

- Solo genera códigos QR para redes WiFi (formato WIFI:)
- No guarda imágenes PNG (solo salida de consola)
- La configuración WiFi está hardcodeada en el código fuente
