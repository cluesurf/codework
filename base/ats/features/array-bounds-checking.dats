#include "share/atspre_staload.hats"

fun read_at {n:nat} (nums: arrayref (int, n), length: int n, index: int): int = let
  val checked = g1ofg0 (index)
in
  if checked >= 0 && checked < length then nums[checked]
  else $raise (ArraySubscriptExn ())
end

implement main0 () = let
  val nums = arrayref_make_list<int> (3, $list{int} (10, 20, 30))
  val valid = read_at (nums, 3, 2)
  val trapped =
    try let
      val _ = read_at (nums, 3, 5)
    in
      false
    end with
      | ~ArraySubscriptExn () => true
  val () = assertloc (valid = 30 && trapped = true)
in
  println! (valid, ", trapped=", trapped)
end
