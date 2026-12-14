import gleam/list
import gleam/string

pub fn address() -> String {
  "Line 1
Line 2"
}

pub fn line_count() -> Int {
  address()
  |> string.split("\n")
  |> list.length
}
