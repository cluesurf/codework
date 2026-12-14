/--
Doubles an integer input.
Example verified below via `#guard` (and checked in Verso doc builds):
`double 4 == 8`
-/
def double (n : Int) : Int :=
  2 * n

#guard double 4 == 8
