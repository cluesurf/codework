fun readAt (nums, index) =
  Array.sub (nums, index)

val nums = Array.fromList [10, 20, 30]
val valid = readAt (nums, 2)
val outOfBounds =
  (Int.toString (readAt (nums, 5))) handle Subscript => "Subscript"

val () =
  print (Int.toString valid ^ ", " ^ outOfBounds ^ "\n")
