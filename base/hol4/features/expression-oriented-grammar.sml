fun parity (n : int) : string =
  let
    val label = if n mod 2 = 0 then "even" else "odd"
  in
    label
  end

val evenResult = parity 4
val oddResult = parity 7
val verified = (evenResult = "even") andalso (oddResult = "odd")
