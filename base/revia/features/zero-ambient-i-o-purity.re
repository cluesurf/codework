re 0.1 compact
unit @pure_text

// Declaring zero cap entries guarantees no clock, filesystem, or env access.
fn @normalize_name(%s: text.utf8) -> text.utf8 {
  return text.trim(%s)
}

fn @demo() -> text.utf8 {
  return @normalize_name(" Ada ")
}
