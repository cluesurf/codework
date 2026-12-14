fun sumPair (pair : int * int) =
  let
    val (x, y) = pair
  in
    x + y
  end

(* A refutable local binding such as `val SOME v = opt` is flagged as
   nonexhaustive by the compiler; handle both branches with case instead. *)
fun unwrapOrZero opt =
  case opt of
    SOME v => v
  | NONE => 0

val () =
  print (
    Int.toString (sumPair (2, 5)) ^ ", " ^
    Int.toString (unwrapOrZero (SOME 5)) ^ "\n"
  )
