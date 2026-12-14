module type Step = {
  let delta: int;
};

module MakeCounter = (S: Step) => {
  let increment = value => value + S.delta;
};

module StepFive = {
  let delta = 5;
};

module CounterByFive = MakeCounter(StepFive);

let () = {
  assert(CounterByFive.increment(10) == 15);
  Printf.printf("%d\n", CounterByFive.increment(10));
};
