fn join_two(
  first : String,
  second : String,
) -> String {
  "\{first}-\{second}"
}

fn main {
  let colors = [
    "red",
    "green",
    "blue",
  ]
  println("\{colors.length()} \{join_two("red", "blue",)}")
}
