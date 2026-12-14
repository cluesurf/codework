def string_length(text: String) -> Nat:
  match text:
    case SNil{}:
      0n
    case SCon{_, tail}:
      1n + string_length(tail)

def main() -> String & Nat:
  greeting = "Hello, \"world\"\n"
  (greeting, string_length(greeting))
