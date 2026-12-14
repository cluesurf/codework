def inspect_pair(pair: String & U64) -> String & U64:
  match pair:
    case (first, second):
      (first, second)

def main() -> String & U64:
  inspect_pair(("Ada", 1843))
