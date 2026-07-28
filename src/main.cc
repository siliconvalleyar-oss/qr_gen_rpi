#include <iostream>
#include <cstdio>
#include <qrencode.h>
#include <stdexcept>

namespace qr {

struct WifiConfig {
    const char* ssid;
    const char* password;
    const char* auth;
};

const char* build_wifi_string(const WifiConfig& wifi) {
    static char buffer[256];
    std::snprintf(buffer, sizeof(buffer), "WIFI:T:%s;S:%s;P:%s;;",
                  wifi.auth, wifi.ssid, wifi.password);
    return buffer;
}

QRcode* generate_qr(const char* data) {
    QRcode* qr = QRcode_encodeString(data, 0, QR_ECLEVEL_L, QR_MODE_8, 1);
    if (!qr) {
        throw std::runtime_error("Error al generar el código QR");
    }
    return qr;
}

void print_qr(const QRcode* qr) {
    for (int y = 0; y < qr->width; ++y) {
        for (int x = 0; x < qr->width; ++x) {
            std::cout << (qr->data[y * qr->width + x] & 1 ? "██" : "  ");
        }
        std::cout << '\n';
    }
}

void free_qr(QRcode* qr) {
    if (qr) {
        QRcode_free(qr);
    }
}

WifiConfig default_wifi_config() {
    return {"MiRedWiFi", "MiContraseña123", "WPA"};
}

} // namespace qr

int main() {
    try {
        const qr::WifiConfig wifi = qr::default_wifi_config();
        const char* wifi_string = qr::build_wifi_string(wifi);

        std::cout << "Generando código QR para WiFi: " << wifi.ssid << "\n\n";

        qr::QRcode* qr = qr::generate_qr(wifi_string);
        qr::print_qr(qr);
        qr::free_qr(qr);

        return 0;
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << '\n';
        return 1;
    }
}
