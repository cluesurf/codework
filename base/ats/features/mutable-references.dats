#include "share/atspre_staload.hats"

fun add_five (cell: ref (int)): void =
  !cell := !cell + 5

implement main0 () = let
  val total = ref<int> (10)
  val () = add_five (total)
  val result = !total
  val () = assertloc (result = 15)
in
  println! (result)
end
