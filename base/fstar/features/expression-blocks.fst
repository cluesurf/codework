module ExpressionBlocks

open FStar.Mul

let area : int =
  begin
    let width = 6 in
    let height = 7 in
    width * height
  end

// `width` and `height` are not in scope outside the `begin`/`end` block.

let verify_area () : Lemma (area == 42) = ()
