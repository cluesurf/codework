module type CounterSig = {
  type t
  let zero: t
  let inc: t => t
  let value: t => int
}

module Counter: CounterSig = {
  type t = int
  let zero = 0
  let inc = count => count + 1
  let value = count => count
  let reset = _ => 0
}

let count = Counter.value(Counter.inc(Counter.zero))
// `Counter.reset(Counter.zero)` fails at compile time because `reset` is not in CounterSig.

assert(count == 1)
Console.log(count)
