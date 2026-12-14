let history: array<int> = []

// ReScript `@` decorators are compile-time attributes (such as `@inline`);
// runtime call interception composes a typed higher-order wrapper.
let traceCalls = (fn: int => int): (int => int) => value => {
  history->Array.push(value)
  fn(value)
}

@inline
let tripleBase = (x: int): int => x * 3

let triple = traceCalls(tripleBase)

let first = triple(4)
let second = triple(7)
assert(first == 12 && second == 21)
assert(history == [4, 7])
Console.log((first, second, history))
