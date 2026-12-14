type Nest(-T: Type):
  case Leaf:
    value: T
  case Branch:
    nested: Nest(T & T)

def depth(-T: Type, tree: Nest(T)) -> Nat:
  match tree:
    case Leaf{_}:
      0n
    case Branch{nested}:
      1n + depth(T & T, nested)

def main() -> Nat & Nat:
  shallow = Leaf{1}
  deep = Branch{Branch{Leaf{((1, 2), (3, 4))}}}
  (depth(U64, shallow), depth(U64, deep))
