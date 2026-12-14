class TokenIssuer {
    final String algorithm() {
        return 'SHA-256'
    }

    String label() {
        return 'default-issuer'
    }
}

class CustomIssuer extends TokenIssuer {
    @Override
    String label() {
        return 'custom-issuer'
    }
    // String algorithm() { 'MD5' } // compile error: cannot override final method
}

def issuer = new CustomIssuer()
assert issuer.algorithm() == 'SHA-256'
assert issuer.label() == 'custom-issuer'
println "${issuer.label()}: ${issuer.algorithm()}"
