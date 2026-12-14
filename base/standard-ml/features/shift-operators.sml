val leftShifted = Word32.toIntX (Word32.<< (0w3, 0w2))
val negSixteen = Word32.fromInt ~16
val arithRight = Word32.toIntX (Word32.~>> (negSixteen, 0w2))
val logicalRight = Word32.toLargeInt (Word32.>> (negSixteen, 0w2))

val () =
  print (
    Int.toString leftShifted ^ ", " ^
    Int.toString arithRight ^ ", " ^
    LargeInt.toString logicalRight ^ "\n"
  )
