class TokenIssuer extends string {
  TokenIssuer() { this = "custom" }
  final string algorithm() { result = "SHA-256" }
  string label() { result = "default" }
}

class CustomIssuer extends TokenIssuer {
  override string label() { result = "custom-issuer" }
  // Attempting to override final algorithm() is rejected at compile time.
}

from CustomIssuer issuer
select issuer.algorithm(), issuer.label()
