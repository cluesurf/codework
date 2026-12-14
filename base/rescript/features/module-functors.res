module type Step = {
  let delta: int
}

module MakeCounter = (S: Step) => {
  let increment = (value: int): int => value + S.delta
}

module StepFive = {
  let delta = 5
}

module CounterByFive = MakeCounter(StepFive)

let result = CounterByFive.increment(10)
assert(result == 15)
Console.log(result)
