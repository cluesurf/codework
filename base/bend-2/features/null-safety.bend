type Option(-A: Type):
  case None:
  case Some:
    value: A

def find_city(code: String) -> Option(String):
  match code:
    case "BKY":
      Some{"Berkeley"}
    case _:
      None{}

def city_or_unknown(code: String) -> String:
  match find_city(code):
    case Some{city}:
      city
    case None{}:
      "unknown"

def main() -> String & String:
  (city_or_unknown("BKY"), city_or_unknown("ZZZ"))
