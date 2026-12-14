import gleam/list

pub const colors: List(String) = [
  "red",
  "green",
  "blue",
]

pub fn join_two(
  first: String,
  second: String,
) -> String {
  first <> "-" <> second
}

pub fn demo() -> #(Int, String) {
  #(
    list.length(colors),
    join_two(
      "red",
      "blue",
    ),
  )
}
