signature DISTANCE = sig
  type t
  val ofInt : int -> t
  val toInt : t -> int
  val add : t * t -> t
end

structure Meters :> DISTANCE = struct
  type t = int
  fun ofInt n = n
  fun toInt n = n
  fun add (a, b) = a + b
end

val total = Meters.toInt (Meters.add (Meters.ofInt 3, Meters.ofInt 4))

(* Meters.ofInt 3 + 4 fails: opaque ascription (:>) hides that t = int. *)
val () =
  print (Int.toString total ^ "\n")
