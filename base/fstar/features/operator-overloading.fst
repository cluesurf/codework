module OperatorOverloading

type vec2 = {
  x : int;
  y : int;
}

let ( + ) (u v : vec2) : vec2 = {
  x = Prims.op_Addition u.x v.x;
  y = Prims.op_Addition u.y v.y;
}

let combined : vec2 = { x = 1; y = 2 } + { x = 3; y = 4 }

let verify_vec2 () : Lemma (combined == { x = 4; y = 6 }) = ()
