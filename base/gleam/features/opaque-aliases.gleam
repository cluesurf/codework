import gleam/string

pub opaque type Token {
  Token(raw: String)
}

pub fn issue_token(raw: String) -> Token {
  Token(raw: raw)
}

pub fn token_prefix(token: Token) -> String {
  let Token(raw) = token
  string.slice(from: raw, at_index: 0, length: 3)
}

pub fn demo() -> String {
  // Outside modules cannot construct Token or pass a raw String to token_prefix.
  token_prefix(issue_token("abc123"))
}
