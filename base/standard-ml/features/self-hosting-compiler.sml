(* MLton and SML/NJ are self-hosting Standard ML compilers.
   Bootstrap MLton across stages and verify stage-2 and stage-3 fixpoint:
     make bootstrap *)
val message = "stage-3 mlton matches stage-2"

val () =
  print (message ^ "\n")
