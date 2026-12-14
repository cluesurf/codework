#include "share/atspre_staload.hats"

fn add_one (value: int): int = value + 1
fn square (value: int): int = value * value

fun apply_all (operations: List0 (int -> int), initial: int): int =
  case+ operations of
  | list_nil () => initial
  | list_cons (operation, rest) => apply_all (rest, operation (initial))

implement main0 () = let
  val pipeline = $list{int -> int} (add_one, square)
  val result = apply_all (pipeline, 3)
  val () = assertloc (result = 16)
in
  println! (result)
end
