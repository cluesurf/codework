signature COUNTER_SIG =
sig
  type t
  val zero : t
  val inc : t -> t
  val value : t -> int
end

structure Counter : COUNTER_SIG =
struct
  type t = int
  val zero = 0
  fun inc n = n + 1
  fun value n = n
  fun reset _ = 0
end

val count = Counter.value (Counter.inc Counter.zero)
(* Counter.reset is hidden outside Counter by COUNTER_SIG. *)
val checked = (count = 1)
