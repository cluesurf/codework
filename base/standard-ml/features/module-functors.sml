signature STEP = sig
  val delta : int
end

functor MakeCounter (Step : STEP) = struct
  fun increment n = n + Step.delta
end

structure StepFive : STEP = struct
  val delta = 5
end

structure CounterByFive = MakeCounter (StepFive)

val () =
  print (Int.toString (CounterByFive.increment 10) ^ "\n")
