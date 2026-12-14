#include "share/atspre_staload.hats"

// ':<>' forbids console I/O (!wrt), mutable refs (!ref), exceptions (!exn), and divergence (!ntm).
fun square_sum (first: int, second: int):<> int =
  first * first + second * second

// Attempting I/O inside a pure ':<>' signature fails at compile time:
// fun impure_attempt (x: int):<> int = (println! (x); x)

implement main0 () = let
  val result = square_sum (3, 4)
  val () = assertloc (result = 25)
in
  println! (result)
end
