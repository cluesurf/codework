import std.stdio : writeln;

class TokenIssuer {
    final string algorithm() const {
        return "SHA-256";
    }

    string label() const {
        return "default";
    }
}

class CustomIssuer : TokenIssuer {
    override string label() const {
        return "custom";
    }
    // override string algorithm() const { return "MD5"; } // compile error: cannot override final function
}

void main() {
    auto issuer = new CustomIssuer();
    writeln(issuer.algorithm(), " ", issuer.label());
}
