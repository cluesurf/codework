module AnonymousFunctions

let make_adder (step : int) : int -> int =
  fun x -> x + step

let add_five : int -> int = make_adder 5

let verify_closures () : Lemma
  (add_five 7 == 12 /\ make_adder 10 3 == 13) = ()
