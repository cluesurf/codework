#include "share/atspre_staload.hats"
#include "code.dats"

implement main0 () = let
  val s0 = initial_state ()
  val s1 = step_action (s0, 0)
  val s2 = step_action (s1, 1)
  val s3 = step_action (s2, 3)
  val s4 = step_action (s3, 2)
  val s5 = step_action (s4, 4)
  val PState (p1, p2, owner) = s5
  prval () = safe_implies_mutex {p1, p2, owner} ()
  val () = assertloc (p1 = 0 && p2 = 2 && owner = 2)
in
  println! ("pass")
end
