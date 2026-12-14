def parse_number(text: String) -> U64:
  match text:
    case "42":
      42
    case _:
      0

def shadow_demo() -> U64:
  value = "42"
  value = parse_number(value)
  value = value * 2
  value

def main() -> U64:
  shadow_demo()
