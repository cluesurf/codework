module type Step = sig
  val delta : int
end

module MakeCounter (S : Step) = struct
  let increment value = value + S.delta
end

module StepFive = struct
  let delta = 5
end

module CounterByFive = MakeCounter (StepFive)

let () = Printf.printf "%d\n" (CounterByFive.increment 10)
