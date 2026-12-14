module StateThreadEncapsulation

module HS = FStar.HyperStack
open FStar.HyperStack.ST
module B = LowStar.Buffer
open LowStar.BufferOps

let sum_mutably (items : list int)
  : Stack int
      (requires fun _ -> True)
      (ensures fun h0 _ h1 -> B.modifies B.loc_none h0 h1) =
  push_frame ();
  let acc = B.alloca 0 1ul in
  let rec loop (xs : list int)
    : Stack unit
        (requires fun h -> B.live h acc)
        (ensures fun h0 _ h1 -> B.modifies (B.loc_buffer acc) h0 h1) =
    match xs with
    | [] -> ()
    | x :: rest ->
        acc.(0ul) <- acc.(0ul) + x;
        loop rest
  in
  loop items;
  let total = acc.(0ul) in
  pop_frame ();
  total
