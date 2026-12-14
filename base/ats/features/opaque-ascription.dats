#include "share/atspre_staload.hats"

// Abstract type declaration seals representation equality outside the local block:
abstype meters
extern fun meters_of_int (value: int): meters
extern fun meters_add (left: meters, right: meters): meters
extern fun meters_to_int (distance: meters): int

local
  assume meters = int
in
  implement meters_of_int (value) = value
  implement meters_add (left, right) = left + right
  implement meters_to_int (distance) = distance
end

implement main0 () = let
  val total = meters_to_int (meters_add (meters_of_int (3), meters_of_int (4)))
  // Treating meters as raw int fails compilation:
  // val bad = meters_of_int (3) + 4
  val () = assertloc (total = 7)
in
  println! (total)
end
