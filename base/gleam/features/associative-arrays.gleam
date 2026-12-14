import gleam/dict

pub fn lookup_updated_score(name: String) -> Result(Int, Nil) {
  let scores =
    dict.from_list([
      #("ada", 95),
      #("lin", 88),
      #("sam", 91),
    ])
  let updated = dict.insert(scores, "lin", 92)
  dict.get(updated, name)
}

pub fn demo() -> #(Result(Int, Nil), Result(Int, Nil)) {
  #(lookup_updated_score("lin"), lookup_updated_score("ada"))
}
