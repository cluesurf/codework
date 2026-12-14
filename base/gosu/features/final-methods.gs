class TokenIssuer {
  final function algorithm() : String {
    return "SHA-256"
  }

  function label() : String {
    return "default"
  }
}

class CustomIssuer extends TokenIssuer {
  override function label() : String {
    return "custom"
  }
  // override function algorithm() : String { return "MD5" } // compile error: final method
}

var issuer = new CustomIssuer()
print("${issuer.label()}:${issuer.algorithm()}")
