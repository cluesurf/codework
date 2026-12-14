#include "share/atspre_staload.hats"

dataprop EVEN (int) =
  | EvZero (0) of ()
  | {n:nat} EvStep (n + 2) of EVEN (n)

prval proof_even_four: EVEN (4) = EvStep (EvStep (EvZero ()))

// EVEN (3) is uninhabited because no constructor produces an odd index.
fun accept_even {n:nat} (pf: EVEN (n) | value: int n): int n = value

implement main0 () = let
  val verified = accept_even (proof_even_four | 4)
  val () = assertloc (verified = 4)
in
  println! ("verified even ", verified)
end
