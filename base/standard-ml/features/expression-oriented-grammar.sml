fun parity n =
  let
    val label = if n mod 2 = 0 then "even" else "odd"
  in
    label
  end

val evenLabel = parity 4
val oddLabel = parity 7

val () =
  print (evenLabel ^ ", " ^ oddLabel ^ "\n")
