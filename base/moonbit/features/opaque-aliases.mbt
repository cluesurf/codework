// In package `auth`, `pub struct Token(String)` hides its representation from other packages.
pub struct Token(String)

pub fn issue_token(raw : String) -> Token {
  Token(raw)
}

pub fn token_prefix(token : Token) -> String {
  token.0[:3].to_string()
}

fn main {
  let token = issue_token("abc123")
  // token_prefix("abc123") // compile error: expected Token, found String
  println(token_prefix(token))
}
