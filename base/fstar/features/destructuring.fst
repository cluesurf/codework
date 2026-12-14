module Destructuring

type point = {
  x : int;
  y : int;
}

let unpack_values () : int & int & string & int =
  let { x = x; y = y } = { x = 3; y = 4 } in
  let (name, score) = ("Ada", 42) in
  (x, y, name, score)

let verify_unpack () : Lemma (unpack_values () == (3, 4, "Ada", 42)) = ()
