import gleam/list
import gleam/string

pub fn normalize_name(raw: String) -> String {
  raw
  |> string.trim
  |> string.split(" ")
  |> list.filter(fn(word) { word != "" })
  |> list.map(string.capitalise)
  |> string.join(" ")
}
