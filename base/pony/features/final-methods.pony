trait val IssuerLabel
  fun label(): String => "default"

// Concrete classes in Pony cannot be subclassed, so their methods are final.
class val TokenIssuer
  fun algorithm(): String => "SHA-256"

class val CustomIssuer is IssuerLabel
  let _issuer: TokenIssuer = TokenIssuer

  fun label(): String => "custom"
  fun algorithm(): String => _issuer.algorithm()

actor Main
  new create(env: Env) =>
    // `class BadIssuer is TokenIssuer` is rejected at compile time (classes are final).
    let custom = CustomIssuer
    env.out.print(custom.algorithm()) // SHA-256
    env.out.print(custom.label())     // custom
