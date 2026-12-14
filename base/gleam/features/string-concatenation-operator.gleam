pub fn full_name(first: String, last: String) -> String {
  let joined = first <> " " <> last
  joined
}

pub fn demo() -> #(String, String) {
  #(full_name("Ada", "Lovelace"), "v" <> "2")
}
