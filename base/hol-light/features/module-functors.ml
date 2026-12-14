(* Functors parameterize one module implementation over another module signature. *)
module type STEP = sig
  val delta : int
end;;

module MakeCounter (S : STEP) = struct
  let increment value = value + S.delta
end;;

module StepFive = struct
  let delta = 5
end;;

module CounterByFive = MakeCounter (StepFive);;

let () =
  assert (CounterByFive.increment 10 = 15);
  Printf.printf "%d\n" (CounterByFive.increment 10);;
