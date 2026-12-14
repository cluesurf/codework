val maskA : Word.word = 0wxC (* 0b1100 *)
val maskB : Word.word = 0wxA (* 0b1010 *)

val bitAnd = Word.andb (maskA, maskB)
val bitOr = Word.orb (maskA, maskB)
val bitXor = Word.xorb (maskA, maskB)
val bitNot4 = Word.andb (Word.notb maskA, 0wxF)

val () =
  print (
    Int.toString (Word.toInt bitAnd) ^ ", " ^
    Int.toString (Word.toInt bitOr) ^ ", " ^
    Int.toString (Word.toInt bitXor) ^ ", " ^
    Int.toString (Word.toInt bitNot4) ^ "\n"
  )
