module RegionTypes

module HS = FStar.HyperStack
open FStar.HyperStack.ST

let sum_in_region ()
  : Stack int
      (requires fun _ -> True)
      (ensures fun h0 _ h1 -> modifies_none h0 h1) =
  push_frame ();
  let r = get_tip () in
  let node_a : ref int = ralloc r 7 in
  let node_b : ref int = ralloc r 8 in
  let total = !node_a + !node_b in
  pop_frame ();
  // Returning `node_a` or `node_b` past `pop_frame ()` fails static liveness checking.
  total
