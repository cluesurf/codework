type Result(-T: Type, -E: Type):
  case Ok:
    value: T
  case Err:
    message: E

def parse_port(text: String) -> Result(U64, String):
  match text:
    case "8080":
      Ok{8080}
    case "0":
      Err{"out of range"}
    case _:
      Err{"invalid port"}

def main() -> Result(U64, String) & Result(U64, String) & Result(U64, String):
  (parse_port("8080"), parse_port("0"), parse_port("abc"))
