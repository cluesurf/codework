fun checkedAdd8 (a : Word8.word, b : Word8.word) : Word8.word option =
  if Word8.> (b, Word8.- (0w255, a)) then NONE
  else SOME (Word8.+ (a, b))

val valid = checkedAdd8 (0w200, 0w50)
val overflow = checkedAdd8 (0w250, 0w10)

fun showOpt NONE = "Overflow"
  | showOpt (SOME w) = Int.toString (Word8.toInt w)

(* Signed Int arithmetic in Standard ML traps overflow natively via Overflow. *)
val () =
  print (showOpt valid ^ ", " ^ showOpt overflow ^ "\n")
