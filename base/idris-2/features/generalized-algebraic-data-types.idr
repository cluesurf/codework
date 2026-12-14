module GeneralizedAlgebraicDataTypes

data Expr : Type -> Type where
  IntLit : Int -> Expr Int
  BoolLit : Bool -> Expr Bool
  Add : Expr Int -> Expr Int -> Expr Int

total
eval : Expr a -> a
eval (IntLit n) = n
eval (BoolLit b) = b
eval (Add left right) = eval left + eval right

sumValue : Int
sumValue = eval (Add (IntLit 2) (IntLit 5))

flagValue : Bool
flagValue = eval (BoolLit True)
