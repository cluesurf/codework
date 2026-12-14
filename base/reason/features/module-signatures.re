module type CounterSig = {
  type t;
  let zero: t;
  let inc: t => t;
  let value: t => int;
};

module Counter: CounterSig = {
  type t = int;
  let zero = 0;
  let inc = count => count + 1;
  let value = count => count;
  let reset = _ => 0;
};

/* `Counter.reset(Counter.zero)` fails to compile because `reset` is hidden by CounterSig. */
let () = {
  let result = Counter.value(Counter.inc(Counter.zero));
  assert(result == 1);
  Printf.printf("%d\n", result);
};
