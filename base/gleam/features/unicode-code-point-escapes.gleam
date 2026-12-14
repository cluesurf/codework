import gleam/list
import gleam/string

pub fn badge() -> String {
  "\u{03BB} \u{1F680}"
}

pub fn scalar_values() -> List(Int) {
  badge()
  |> string.to_utf_codepoints
  |> list.map(string.utf_codepoint_to_int)
}
