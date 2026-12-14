class TokenIssuer {
  final String algorithm() {
    return "SHA-256";
  }

  String label() {
    return "default";
  }
}

class CustomIssuer extends TokenIssuer {
  String label() {
    return "custom";
  }
  // Overriding `algorithm()` here is rejected at compile time.
}
