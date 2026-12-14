signature STEP =
sig
  val delta : int
end

functor MakeCounter (Step : STEP) =
struct
  fun increment (n : int) : int = n + Step.delta
end

structure StepFive : STEP =
struct
  val delta = 5
end

structure CounterByFive = MakeCounter (StepFive)

val result = CounterByFive.increment 10
val checked = (result = 15)
