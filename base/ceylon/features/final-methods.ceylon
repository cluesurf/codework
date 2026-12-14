class TokenIssuer() {
    // Methods without `default` are non-overridable (final) in Ceylon.
    shared String algorithm() => "SHA-256";
    shared default String label() => "base";
}

class CustomIssuer() extends TokenIssuer() {
    shared actual String label() => "custom";
    // shared actual String algorithm() => "MD5"; // Compile-time error: cannot refine non-default member
}

shared void run() {
    value issuer = CustomIssuer();
    print(issuer.algorithm());
    print(issuer.label());
}
