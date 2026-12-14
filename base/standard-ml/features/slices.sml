val items = Vector.fromList [10, 20, 30, 40, 50]

(* Zero-copy slice over indices 1..4 (start index 1, length 3). *)
val middle = VectorSlice.slice (items, 1, SOME 3)
val total = VectorSlice.foldl (op +) 0 middle

val () =
  print (Int.toString total ^ "\n")
