#include "share/atspre_staload.hats"
#include "code.dats"

implement main0 () = let
  val (pf_id | r_id) = add_nat (3, 0)
  prval pf_id_right = add_zero_right {3} ()
  val (pf_ab | r_ab) = add_nat (2, 3)
  val (pf_ba | r_ba) = add_nat (3, 2)
  prval pf_comm = add_commutativity (pf_ab)
  val () = assertloc (r_id = 3)
  val () = assertloc (r_ab = r_ba)
in
  println! ("pass")
end
