signature COUNTER_SIG = sig
  type t
  val zero : t
  val inc : t -> t
  val value : t -> int
end

structure Counter :> COUNTER_SIG = struct
  type t = int
  val zero = 0
  fun inc n = n + 1
  fun value n = n
  fun reset _ = 0
end

val current = Counter.value (Counter.inc Counter.zero)

(* Counter.reset is hidden by COUNTER_SIG and fails to compile if referenced. *)
val () =
  print (Int.toString current ^ "\n")
