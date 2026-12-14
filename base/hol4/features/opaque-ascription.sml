signature DISTANCE =
sig
  type t
  val ofInt : int -> t
  val add : t * t -> t
  val toInt : t -> int
end

structure Meters :> DISTANCE =
struct
  type t = int
  fun ofInt n = n
  fun add (a, b) = a + b
  fun toInt n = n
end

val total = Meters.toInt (Meters.add (Meters.ofInt 3, Meters.ofInt 4))
(* Meters.ofInt 3 + 4 fails to compile because :> seals Meters.t abstractly. *)
val checked = (total = 7)
