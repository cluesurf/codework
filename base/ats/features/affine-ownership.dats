#include "share/atspre_staload.hats"

// ATS2 enforces strict linearity by default; affine (at-most-once) ownership
// is modeled with a linear viewtype plus an explicit drop destructor.
datavtype ticket = Ticket of (int)

fun redeem (item: ticket): string = let
  val ~Ticket (id) = item
in
  strptr2string (string0_append ("redeemed-", strptr2string (g0int2string (id))))
end

fun drop_ticket (item: ticket): void = let
  val ~Ticket (_) = item
in
  ()
end

implement main0 () = let
  val used = Ticket (42)
  val unused = Ticket (99)
  val message = redeem (used)
  // Reusing 'used' after move to redeem fails compilation; 'unused' is dropped explicitly.
  val () = drop_ticket (unused)
  val () = assertloc (message = "redeemed-42")
in
  println! (message)
end
