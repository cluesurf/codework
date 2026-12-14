#include "share/atspre_staload.hats"

fun safe_divides (divisor: int, dividend: int): bool =
  (divisor != 0) && (dividend mod divisor = 0)

fun probe_side_effect (probe_count: ref (int)): bool = let
  val () = !probe_count := !probe_count + 1
in
  true
end

implement main0 () = let
  val probe_count = ref<int> (0)
  val safe_check = safe_divides (0, 10)
  val short_or = true || probe_side_effect (probe_count)
  val () = assertloc (safe_check = false)
  val () = assertloc (short_or = true)
  val () = assertloc (!probe_count = 0)
in
  println! (safe_check, ", ", short_or, ", ", !probe_count)
end
