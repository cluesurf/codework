val small : Int8.int = 127
val port : Word16.word = 0w65535
val counter : Int64.int = 1000000000000

val int8Bytes = Option.valOf Int8.precision div 8
val uint16Bytes = Word16.wordSize div 8
val int64Bytes = Option.valOf Int64.precision div 8

val () =
  print (
    Int8.toString small ^ " (" ^ Int.toString int8Bytes ^ "B), " ^
    Word16.fmt StringCvt.DEC port ^ " (" ^ Int.toString uint16Bytes ^ "B), " ^
    Int64.toString counter ^ " (" ^ Int.toString int64Bytes ^ "B)\n"
  )
