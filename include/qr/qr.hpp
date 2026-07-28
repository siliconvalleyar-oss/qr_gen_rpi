#ifndef QR_QR_HPP
#define QR_QR_HPP

#include <string>
#include <memory>
#include <stdexcept>

namespace QR {

struct WifiConfig {
    std::string ssid;
    std::string password;
    std::string auth;
};

class QR {
public:
    explicit QR(WifiConfig config = default_config());
    ~QR();

    void Run() const;

private:
    WifiConfig config_;
    static WifiConfig default_config();
};

} // namespace QR

#endif // QR_QR_HPP
