#include "share/atspre_staload.hats"
#include "code.dats"

implement main0 () = let
  val sample : slist (0, 3) =
    slist_cons (1, slist_cons (4, slist_cons (7, slist_nil ())))
  val updated : slist (0, 4) = insert_sorted (5, sample)
  val () = assertloc (member_slist (5, updated))
  val () = assertloc (member_slist (4, updated))
  val () = assertloc (member_slist (1, updated))
  val () = assertloc (member_slist (7, updated))
  val () = assertloc (~(member_slist (6, updated)))
in
  println! ("pass")
end
