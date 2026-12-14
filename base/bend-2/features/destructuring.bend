type Point:
  case Pt:
    x: U64
    y: U64

def destructure_demo() -> U64 & U64 & String & U64:
  point = Pt{3, 4}
  entry = ("Ada", 42)
  match point entry:
    case Pt{x, y} (name, score):
      (x, y, name, score)

def main() -> U64 & U64 & String & U64:
  destructure_demo()
