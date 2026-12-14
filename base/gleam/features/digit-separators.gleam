pub fn one_million_matches() -> Bool {
  let separated = 1_000_000
  let plain = 1000000
  separated == plain
}

pub fn demo() -> #(Int, Bool) {
  #(1_000_000, one_million_matches())
}
