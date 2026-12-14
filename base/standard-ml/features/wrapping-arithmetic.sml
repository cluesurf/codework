(* Unsigned Word8 arithmetic in Standard ML wraps modulo 256 without trapping. *)
val wrappedAdd = Word8.+ (0w250, 0w10)
val wrappedSub = Word8.- (0w2, 0w5)

val () =
  print (
    Int.toString (Word8.toInt wrappedAdd) ^ ", " ^
    Int.toString (Word8.toInt wrappedSub) ^ "\n"
  )
