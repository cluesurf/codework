#include "share/atspre_staload.hats"

abstype user_tag
abstype order_tag

datatype tagged_id (tag: type) = TaggedId of (int)

fun find_user (id: tagged_id (user_tag)): string = let
  val TaggedId (number) = id
in
  strptr2string (string0_append ("user#", strptr2string (g0int2string (number))))
end

implement main0 () = let
  val user_id: tagged_id (user_tag) = TaggedId (7)
  val order_id: tagged_id (order_tag) = TaggedId (7)
  val label = find_user (user_id)
  // Passing tagged_id (order_tag) to find_user fails at compile time:
  // val bad = find_user (order_id)
  val TaggedId (order_number) = order_id
  val () = assertloc (label = "user#7" && order_number = 7)
in
  println! (label)
end
