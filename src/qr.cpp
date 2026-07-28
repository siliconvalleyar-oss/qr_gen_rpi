#include "qr/qr.hpp"
#include <cstdio>
#include <qrencode.h>
#include <iostream>

namespace QR {

QR::QR(WifiConfig config)
    : config_(std::move(config)) {
}

QR::~QR() = default;

WifiConfig QR::default_config() {
    return {"MiRedWiFi", "MiContraseña123", "WPA"};
}

void QR::Run() const {
    char buffer[256];
    std::snprintf(buffer, sizeof(buffer), "WIFI:T:%s;S:%s;P:%s;;",
                  config_.auth.c_str(),
                  config_.ssid.c_str(),
                  config_.password.c_str());

    std::cout << "Generando código QR para WiFi: " << config_.ssid << "\n\n";

    QRcode* qr = QRcode_encodeString(buffer, 0, QR_ECLEVEL_L, QR_MODE_8, 1);
    if (!qr) {
        throw std::runtime_error("Error al generar el código QR");
    }

    for (int y = 0; y < qr->width; ++y) {
        for (int x = 0; x < qr->width; ++x) {
            std::cout << (qr->data[y * qr->width + x] & 1 ? "██" : "  ");
        }
        std::cout << '\n';
    }

    QRcode_free(qr);
}

} // namespace QR
