#include "share/atspre_staload.hats"

fun add_ten_locally (amount: int): int = let
  var copy: int = amount
  val () = copy := copy + 10
in
  copy
end

implement main0 () = let
  val price: int = 50
  val adjusted = add_ten_locally (price)
  val () = assertloc (adjusted = 60)
  val () = assertloc (price = 50)
in
  println! (adjusted, ", ", price)
end
