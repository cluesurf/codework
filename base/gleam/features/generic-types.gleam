pub fn first_or_default(items: List(a), fallback: a) -> a {
  case items {
    [first, ..] -> first
    [] -> fallback
  }
}

pub fn demo() -> #(Int, String) {
  #(first_or_default([10, 20], 0), first_or_default([], "none"))
}
