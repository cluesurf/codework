module Auth {
  export
    provides Token, IssueToken, TokenPrefix

  type Token = string

  function IssueToken(raw: string): Token
  {
    raw
  }

  function TokenPrefix(t: Token): string
  {
    if |t| >= 3 then t[..3] else t
  }
}

module App {
  import Auth

  method Main() {
    var token: Auth.Token := Auth.IssueToken("abc123");
    var prefix := Auth.TokenPrefix(token);
    // Auth.TokenPrefix("abc123") is rejected because Token is opaque outside Auth.
    print prefix, "\n";
  }
}
