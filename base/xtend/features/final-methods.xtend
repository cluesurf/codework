class TokenIssuer {
    def final String algorithm() {
        "SHA-256"
    }

    def String label() {
        "default"
    }
}

class CustomIssuer extends TokenIssuer {
    override String label() {
        "custom"
    }

    // override String algorithm() { "MD5" } // compile error: cannot override final method
}

class FinalMethods {
    def static void main(String[] args) {
        val issuer = new CustomIssuer
        println(issuer.algorithm()) // SHA-256
        println(issuer.label())     // custom
    }
}
