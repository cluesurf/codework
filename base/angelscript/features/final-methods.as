class TokenIssuer {
    string algorithm() const final {
        return "SHA-256";
    }

    string label() const {
        return "default";
    }
}

class CustomIssuer : TokenIssuer {
    string label() const override {
        return "custom";
    }
    // string algorithm() const override { return "MD5"; } // compile-time error
}

void main() {
    CustomIssuer issuer;
    print(issuer.algorithm() + " " + issuer.label() + "\n");
}
