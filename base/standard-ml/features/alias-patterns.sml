fun inspect (whole as (x, y)) =
  (x + y, whole)

val (sum1, (a1, b1)) = inspect (3, 7)
val (sum2, (a2, b2)) = inspect (0, 5)

val () =
  print (
    Int.toString sum1 ^ " (" ^ Int.toString a1 ^ "," ^ Int.toString b1 ^ "), " ^
    Int.toString sum2 ^ " (" ^ Int.toString a2 ^ "," ^ Int.toString b2 ^ ")\n"
  )
