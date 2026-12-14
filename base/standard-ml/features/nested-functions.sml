fun hypotenuse (width, height) =
  let
    fun square value = value * value
  in
    Math.sqrt (square width + square height)
  end

val h1 = hypotenuse (3.0, 4.0)
val h2 = hypotenuse (5.0, 12.0)

val () =
  print (Real.toString h1 ^ ", " ^ Real.toString h2 ^ "\n")
