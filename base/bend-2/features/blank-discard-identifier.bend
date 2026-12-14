def second_value(-A: Type, -B: Type, pair: A & B) -> B:
  match pair:
    case (_, value):
      value

def main() -> U64 & String:
  first_result = second_value(U64, U64, (10, 42))
  second_result = second_value(String, String, ("skip", "keep"))
  (first_result, second_result)
