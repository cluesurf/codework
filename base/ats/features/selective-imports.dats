#include "share/atspre_staload.hats"

// Qualified staload keeps 'stats.sats' exports out of unqualified scope;
// only explicitly aliased symbols enter the local namespace.
//   stats.sats declares: min, max, abs
staload Stats = "stats.sats"

macdef min = $Stats.min
macdef max = $Stats.max

implement main0 () = let
  val smallest = min (3, 7)
  val largest = max (3, 7)
  // Referencing unqualified 'abs' from stats.sats is not imported into scope.
  val () = assertloc (smallest = 3 && largest = 7)
in
  println! (smallest, ", ", largest)
end
