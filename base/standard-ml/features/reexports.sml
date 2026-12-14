structure MathInternal = struct
  fun clamp (x, lo, hi) =
    if x < lo then lo
    else if x > hi then hi
    else x
end

structure Prelude = struct
  val clamp = MathInternal.clamp
end

val () =
  print (
    Int.toString (Prelude.clamp (15, 0, 10)) ^ ", " ^
    Int.toString (Prelude.clamp (~2, 0, 10)) ^ "\n"
  )
