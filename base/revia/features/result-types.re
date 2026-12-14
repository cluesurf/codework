re 0.1 compact
unit @ports

fn @parse_port(%raw: text.utf8) -> result<int, text.utf8> {
  return match int.parse(%raw) {
    ok(%p) => {
      if %p >= 1 && %p <= 65535 { ok(%p) }
      else { err("port out of range") }
    }
    err(_) => err("invalid integer")
  }
}

fn @demo() -> list<result<int, text.utf8>> {
  return [@parse_port("8080"), @parse_port("0"), @parse_port("abc")]
}
