val pair = (2, 5)
val (x, y) = pair

(* Refutable patterns like `val SOME v = maybeValue` emit a compiler warning
   for non-exhaustive binding and raise Bind on NONE; handle options via case. *)
fun unwrapOrZero (maybeValue : int option) : int =
  case maybeValue of
      SOME v => v
    | NONE => 0

val sum = x + y
val safe = unwrapOrZero (SOME 9)
val empty = unwrapOrZero NONE
val checked = (sum = 7) andalso (safe = 9) andalso (empty = 0)
