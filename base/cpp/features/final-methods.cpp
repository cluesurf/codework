#include <iostream>
#include <string_view>

class TokenIssuer {
public:
    virtual ~TokenIssuer() = default;
    virtual std::string_view algorithm() const final { return "SHA-256"; }
    virtual std::string_view label() const { return "default"; }
};

class CustomIssuer : public TokenIssuer {
public:
    std::string_view label() const override { return "custom"; }
    // std::string_view algorithm() const override; // compile error: overrides final function
};

int main() {
    CustomIssuer issuer;
    std::cout << issuer.label() << ':' << issuer.algorithm() << '\n';
}
