fun hypotenuse (width : real, height : real) : real =
  let
    fun square (value : real) : real = value * value
  in
    Math.sqrt (square width + square height)
  end

val small = hypotenuse (3.0, 4.0)
val large = hypotenuse (5.0, 12.0)

val checked =
  Real.abs (small - 5.0) < 1e~9 andalso Real.abs (large - 13.0) < 1e~9
