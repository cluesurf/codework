#include "share/atspre_staload.hats"

fun sum_positive (items: arrayref (int, 5)): int = let
  var total: int = 0
  var index: int = 0
  val () =
    for* {i:nat | i <= 5} .<5 - i>. (index: int i, total: int) =>
      (index := 0; index < 5; index := index + 1)
      let
        val current = items[index]
      in
        if current < 0 then continue;
        total := total + current
      end
in
  total
end

implement main0 () = let
  val items = arrayref_make_list<int> (5, $list{int} (3, ~1, 4, ~2, 5))
  val total = sum_positive (items)
  val () = assertloc (total = 12)
in
  println! (total)
end
