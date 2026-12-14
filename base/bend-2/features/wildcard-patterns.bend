def middle(-A: Type, -B: Type, -C: Type, triple: A & B & C) -> B:
  match triple:
    case (_, y, _):
      y

def main() -> U64 & String:
  first = middle(U64, U64, U64, (1, 42, 9))
  second = middle(String, String, String, ("a", "b", "c"))
  (first, second)
