#include "share/atspre_staload.hats"

datatype expr (t@ype) =
  | IntLit (int) of (int)
  | BoolLit (bool) of (bool)
  | Add (int) of (expr (int), expr (int))

fun {a:t@ype}
eval (expression: expr (a)): a =
  case+ expression of
  | IntLit (value) => value
  | BoolLit (flag) => flag
  | Add (left, right) => eval<int> (left) + eval<int> (right)

implement main0 () = let
  val sum_result = eval<int> (Add (IntLit (2), IntLit (5)))
  val bool_result = eval<bool> (BoolLit (true))
  val () = assertloc (sum_result = 7)
  val () = assertloc (bool_result = true)
in
  println! (sum_result, ", ", bool_result)
end
