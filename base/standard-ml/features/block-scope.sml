fun blockScopeDemo () =
  let
    val total = 10
    val innerTotal =
      let
        val total = 25
      in
        total
      end
  in
    (innerTotal, total)
  end

val (innerVal, outerVal) = blockScopeDemo ()

val () =
  print (Int.toString innerVal ^ ", " ^ Int.toString outerVal ^ "\n")
