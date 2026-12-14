fun pairIdentity () =
  let
    val id = fn x => x
  in
    (id 42, id "ok")
  end

val (num, text) = pairIdentity ()

val () =
  print (Int.toString num ^ ", " ^ text ^ "\n")
