val base = 10

fun addBase x = x + base

fun callWithShadowedBase () =
  let
    val base = 100
  in
    addBase 5
  end

val () =
  print (Int.toString (callWithShadowedBase ()) ^ "\n")
