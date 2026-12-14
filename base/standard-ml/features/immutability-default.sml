val base = 10
val next = base + 5

(* Reassigning base is rejected; mutation requires an explicit ref cell. *)
val count = ref 0
val () =
  (count := !count + 1;
   count := !count + 1)

val () =
  print (
    Int.toString base ^ ", " ^
    Int.toString next ^ ", " ^
    Int.toString (!count) ^ "\n"
  )
