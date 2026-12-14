fun sumTo (0 : Int64.int, acc : Int64.int) = acc
  | sumTo (n, acc) = sumTo (n - 1, acc + n)

val total = sumTo (100000, 0)

val () =
  print (Int64.toString total ^ "\n")
