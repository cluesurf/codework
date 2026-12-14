dataprop ADD (int, int, int) =
  | {b:nat} ADDzero (0, b, b) of ()
  | {a:nat; b:nat; r:int} ADDsucc (a + 1, b, r + 1) of ADD (a, b, r)

prfun add_zero_left {a:nat} () : ADD (0, a, a) =
  ADDzero ()

prfun add_zero_right {a:nat} .<a>. () : ADD (a, 0, a) =
  sif a == 0 then
    ADDzero ()
  else
    ADDsucc (add_zero_right {a - 1} ())

prfun add_succ_right {a,b:nat} {r:int} .<a>.
  (pf: ADD (a, b, r)) : ADD (a, b + 1, r + 1) =
  case+ pf of
  | ADDzero () => ADDzero ()
  | ADDsucc (pf1) => ADDsucc (add_succ_right (pf1))

prfun add_commutativity {a,b:nat} {r:int} .<a>.
  (pf: ADD (a, b, r)) : ADD (b, a, r) =
  case+ pf of
  | ADDzero () => add_zero_right {b} ()
  | ADDsucc (pf1) => add_succ_right (add_commutativity (pf1))

fun add_nat {a,b:nat} .<a>. (a: int a, b: int b)
  : [r:nat | r == a + b] (ADD (a, b, r) | int r) =
  if a = 0 then
    (ADDzero () | b)
  else let
    val (pf | rest) = add_nat (a - 1, b)
  in
    (ADDsucc (pf) | rest + 1)
  end
