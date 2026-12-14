class TokenIssuer {
  // Methods without 'virtual' are final by default in Fantom.
  Str algorithm() { return "SHA-256" }
  virtual Str label() { return "default" }
}

class CustomIssuer : TokenIssuer {
  // 'override final' seals this override against further subclasses.
  override final Str label() { return "custom" }
  // override Str algorithm() { return "MD5" } // compile error: non-virtual
}

class FinalMethods {
  static Void main() {
    issuer := CustomIssuer()
    echo("${issuer.algorithm()} ${issuer.label()}")
  }
}
