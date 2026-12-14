(* Hexadecimal literals are built in; binary and octal parse via StringCvt. *)
fun parseRadix radix text =
  Option.valOf (StringCvt.scanString (Int.scan radix) text)

val fromBin = parseRadix StringCvt.BIN "101010"
val fromOct = parseRadix StringCvt.OCT "52"
val fromHex = 0x2A

val allEqual =
  (fromBin = 42) andalso (fromOct = 42) andalso (fromHex = 42)

val () =
  print (Bool.toString allEqual ^ "\n")
