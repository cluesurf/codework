def colors() -> List(String):
  [
    "red",
    "green",
    "blue",
  ]

def join_two(
  first: String,
  second: String,
) -> String:
  first ++ "-" ++ second

def main() -> String:
  join_two(
    "red",
    "blue",
  )
