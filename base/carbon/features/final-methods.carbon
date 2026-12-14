library "final_methods";

base class TokenIssuer {
  // Methods without `virtual` are final in Carbon and cannot be overridden.
  fn Algorithm[self: Self]() -> String {
    return "SHA-256";
  }

  virtual fn Label[self: Self]() -> String {
    return "base-issuer";
  }
}

class CustomIssuer {
  extend base: TokenIssuer;

  impl fn Label[self: Self]() -> String {
    return "custom-issuer";
  }
  // Attempting `impl fn Algorithm[self: Self]() -> String` is a compile error.
}

fn VerifyFinalMethod() -> (String, String) {
  let issuer: CustomIssuer = {};
  return (issuer.Algorithm(), issuer.Label());
}
