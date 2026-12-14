datatype int_list =
    Empty
  | Cons of int * int_list

fun sumList Empty = 0
  | sumList (Cons (head, tail)) = head + sumList tail

val sample = Cons (1, Cons (2, Cons (3, Empty)))
val sampleSum = sumList sample
val emptySum = sumList Empty
val checked = (sampleSum = 6) andalso (emptySum = 0)
