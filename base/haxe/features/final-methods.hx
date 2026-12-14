class TokenIssuer {
    public function new() {}

    public final function algorithm():String {
        return "SHA-256";
    }

    public function label():String {
        return "default";
    }
}

class CustomIssuer extends TokenIssuer {
    public override function label():String {
        return "custom";
    }

    // public override function algorithm():String { return "MD5"; }
    // Compile-time error: Cannot override final method algorithm
}

class Main {
    static function main() {
        final issuer = new CustomIssuer();
        trace(issuer.algorithm());
        trace(issuer.label());
    }
}
