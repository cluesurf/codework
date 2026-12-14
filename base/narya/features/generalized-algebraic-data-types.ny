def Expr : Type -> Type := data [
| intLit. (n : Int) : Expr Int
| boolLit. (b : Bool) : Expr Bool
| addExpr. (x : Expr Int) (y : Expr Int) : Expr Int
]

def eval (A : Type) (e : Expr A) : A := match e [
| intLit. n => n
| boolLit. b => b
| addExpr. x y => addInt (eval Int x) (eval Int y)
]
