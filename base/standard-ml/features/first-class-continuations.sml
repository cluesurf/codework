(* MLton exposes first-class continuations via MLton.Cont.callcc / throw
   (SML/NJ provides the companion SMLofNJ.Cont module). *)
fun aborting () =
  10 + MLton.Cont.callcc (fn k =>
    MLton.Cont.throw (k, 5) + 100)

fun normal () =
  10 + MLton.Cont.callcc (fn _ => 2 + 3)

val () =
  print (
    Int.toString (aborting ()) ^ ", " ^
    Int.toString (normal ()) ^ "\n"
  )
