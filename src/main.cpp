#include <memory>
#include "qr/qr.hpp"

int main() {
    auto APP = std::make_unique<QR::QR>();
    APP->Run();
    return 0;
}
