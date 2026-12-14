module ParameterDestructuring

type point = {
  x : int;
  y : int;
}

let abs_int (n : int) : nat =
  if n < 0 then -n else n

let manhattan ({ x = x; y = y } : point) : nat =
  abs_int x + abs_int y

let verify_manhattan () : Lemma
  (manhattan { x = -3; y = 4 } == 7 /\
   manhattan { x = 0; y = 5 } == 5) = ()
