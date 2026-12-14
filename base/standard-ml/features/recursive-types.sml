datatype int_list = Empty | Cons of int * int_list

fun sumList Empty = 0
  | sumList (Cons (head, tail)) = head + sumList tail

val sample = Cons (1, Cons (2, Cons (3, Empty)))

val () =
  print (
    Int.toString (sumList sample) ^ ", " ^
    Int.toString (sumList Empty) ^ "\n"
  )
