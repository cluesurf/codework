fun doubledFromText () =
  let
    val value = "42"
    val value = Option.valOf (Int.fromString value)
    val value = value * 2
  in
    value
  end

val () =
  print (Int.toString (doubledFromText ()) ^ "\n")
