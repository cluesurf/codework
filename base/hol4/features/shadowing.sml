val finalValue : int =
  let
    val value = "42"
    val value = valOf (Int.fromString value)
    val value = value * 2
  in
    value
  end

val checked = (finalValue = 84)
