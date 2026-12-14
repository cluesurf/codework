#include "share/atspre_staload.hats"

// Public module signature (typically placed in counter.sats):
abstype counter
extern fun counter_zero (): counter
extern fun counter_inc (current: counter): counter
extern fun counter_value (current: counter): int

// Private implementation seals representation and hides internal helper 'reset':
local
  assume counter = int
  fun reset (current: counter): counter = 0
in
  implement counter_zero () = 0
  implement counter_inc (current) = current + 1
  implement counter_value (current) = current
end

implement main0 () = let
  val count = counter_value (counter_inc (counter_zero ()))
  // Calling reset (counter_zero ()) fails at compile time because 'reset' is hidden.
  val () = assertloc (count = 1)
in
  println! (count)
end
