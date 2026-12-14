val probeCount = ref 0

fun probeSideEffect () =
  (probeCount := !probeCount + 1; true)

fun safeDivides (divisor, dividend) =
  divisor <> 0 andalso (dividend mod divisor = 0)

val safeCheck = safeDivides (0, 10)
val shortOr = true orelse probeSideEffect ()

val () =
  print (
    Bool.toString safeCheck ^ ", " ^
    Bool.toString shortOr ^ ", probes=" ^
    Int.toString (!probeCount) ^ "\n"
  )
