class TokenIssuer {
    final func algorithm() -> String {
        "SHA-256"
    }

    func label() -> String {
        "default"
    }
}

class CustomIssuer: TokenIssuer {
    override func label() -> String {
        "custom"
    }
    // override func algorithm() -> String { "MD5" } fails compilation: final method
}

let issuer = CustomIssuer()
print(issuer.algorithm(), issuer.label())
