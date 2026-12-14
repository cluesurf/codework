type Expr(A: Type):
  case IntLit(value: I64): Expr(I64)
  case BoolLit(value: Bool): Expr(Bool)
  case Add(left: Expr(I64), right: Expr(I64)): Expr(I64)

def eval(-A: Type, expr: Expr(A)) -> A:
  match expr:
    case IntLit{value}:
      value
    case BoolLit{value}:
      value
    case Add{left, right}:
      eval(I64, left) + eval(I64, right)

def main() -> I64 & Bool:
  (eval(I64, Add{IntLit{2}, IntLit{5}}), eval(Bool, BoolLit{True{}}))
