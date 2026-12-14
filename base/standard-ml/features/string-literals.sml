val greeting = "Hello, \"world\"\n"
val charCount = String.size greeting

val () =
  (print greeting;
   print (Int.toString charCount ^ "\n"))
