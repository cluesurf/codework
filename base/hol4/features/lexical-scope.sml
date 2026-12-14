val base = 10

fun addBase x = x + base

fun callWithLocalBase () =
  let
    val base = 100
  in
    addBase 5
  end

val result = callWithLocalBase ()
val checked = (result = 15)
