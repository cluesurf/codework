datatype traffic_light = Red | Yellow | Green

(* Every constructor is matched explicitly with no wildcard fallback;
   omitting any variant triggers a compiler non-exhaustive match warning. *)
fun nextLight (light : traffic_light) : traffic_light =
  case light of
      Red => Green
    | Green => Yellow
    | Yellow => Red

val sequence = (nextLight Red, nextLight Green, nextLight Yellow)
val checked = (sequence = (Green, Yellow, Red))
