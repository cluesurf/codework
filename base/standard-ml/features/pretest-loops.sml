fun halvings n =
  let
    val current = ref n
    val steps = ref 0
  in
    while !current > 1 do
      (current := !current div 2;
       steps := !steps + 1);
    !steps
  end

val () =
  print (
    Int.toString (halvings 16) ^ ", " ^
    Int.toString (halvings 1) ^ "\n"
  )
