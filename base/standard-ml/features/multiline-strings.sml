(* String formatting gaps (\ ... \) span a literal across lines cleanly. *)
val address =
  "Line 1\n\
  \Line 2"

val lines = String.fields (fn c => c = #"\n") address
val lineCount = List.length lines

val () =
  print (Int.toString lineCount ^ "\n" ^ address ^ "\n")
