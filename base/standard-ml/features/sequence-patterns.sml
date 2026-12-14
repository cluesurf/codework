fun lastOf (fallback, []) = fallback
  | lastOf (_, [last]) = last
  | lastOf (fallback, _ :: tail) = lastOf (fallback, tail)

fun endsSum [] = 0
  | endsSum [only] = only
  | endsSum (first :: rest) = first + lastOf (first, rest)

val () =
  print (
    Int.toString (endsSum [10, 20, 30, 5]) ^ ", " ^
    Int.toString (endsSum [9]) ^ ", " ^
    Int.toString (endsSum []) ^ "\n"
  )
