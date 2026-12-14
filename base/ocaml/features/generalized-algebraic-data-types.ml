type _ expr =
  | IntLit : int -> int expr
  | BoolLit : bool -> bool expr
  | Add : int expr * int expr -> int expr

let rec eval : type a. a expr -> a = function
  | IntLit n -> n
  | BoolLit b -> b
  | Add (left, right) -> eval left + eval right

let () =
  Printf.printf "%d\n" (eval (Add (IntLit 2, IntLit 5)));
  Printf.printf "%b\n" (eval (BoolLit true))
