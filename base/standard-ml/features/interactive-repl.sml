(* Interactive session in SML/NJ (`sml`) or Poly/ML (`poly`):
     - val x = 21;
     val x = 21 : int
     - x * 2;
     val it = 42 : int *)
val x = 21
val result = x * 2

val () =
  print (Int.toString result ^ "\n")
