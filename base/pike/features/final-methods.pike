class TokenIssuer {
    final string algorithm() {
        return "SHA-256";
    }

    string label() {
        return "default";
    }
}

class CustomIssuer {
    inherit TokenIssuer;

    string label() {
        return "custom";
    }

    // Overriding final algorithm() here produces a compile-time error.
}

int main() {
    CustomIssuer issuer = CustomIssuer();
    write("%s %s\n", issuer->algorithm(), issuer->label());
    return 0;
}
