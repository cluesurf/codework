module GeneralizedAlgebraicDataTypes

type expr : Type0 -> Type0 =
  | IntLit : int -> expr int
  | BoolLit : bool -> expr bool
  | Add : expr int -> expr int -> expr int

let rec eval (#a : Type0) (e : expr a) : Tot a (decreases e) =
  match e with
  | IntLit n -> n
  | BoolLit b -> b
  | Add left right -> eval left + eval right

let verify_eval () : Lemma
  (eval (Add (IntLit 2) (IntLit 5)) == 7 /\
   eval (BoolLit true) == true) = ()
