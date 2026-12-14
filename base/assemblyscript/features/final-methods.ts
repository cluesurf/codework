// AssemblyScript applies `@final` at the class level to prevent subclassing
// and further method overrides.
export class TokenIssuer {
  algorithm(): string {
    return "SHA-256";
  }

  label(): string {
    return "default";
  }
}

@final
export class CustomIssuer extends TokenIssuer {
  label(): string {
    return "custom";
  }
}

// Compile error: cannot extend `@final` class CustomIssuer to override algorithm().
// class BrokenIssuer extends CustomIssuer { algorithm(): string { return "MD5"; } }

const issuer = new CustomIssuer();
assert(issuer.algorithm() == "SHA-256");
assert(issuer.label() == "custom");
