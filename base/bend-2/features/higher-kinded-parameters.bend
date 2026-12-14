type Maybe(-A: Type):
  case Nothing:
  case Just:
    value: A

type Functor(-F: Type -> Type):
  case MkFunctor:
    fmap: (-A: Type) -> (-B: Type) -> (A -> B) -> F(A) -> F(B)

def map_maybe(-A: Type, -B: Type, fn: A -> B, opt: Maybe(A)) -> Maybe(B):
  match opt:
    case Nothing{}:
      Nothing{}
    case Just{value}:
      Just{fn(value)}

def main() -> Maybe(U64):
  match MkFunctor{map_maybe}:
    case MkFunctor{fmap}:
      fmap(U64, U64, lambda x: x + 1, Just{4})
