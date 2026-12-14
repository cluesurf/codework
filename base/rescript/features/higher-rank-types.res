type listMetric = {run: 'a. array<'a> => int}

let applyToBoth = (
  transform: listMetric,
  numbers: array<int>,
  words: array<string>,
): (int, int) => (transform.run(numbers), transform.run(words))

// Passing a monomorphic `array<int> => int` function fails at compile time.
let lengthMetric: listMetric = {run: items => Array.length(items)}
let counts = applyToBoth(lengthMetric, [1, 2, 3], ["a", "b"])

assert(counts == (3, 2))
Console.log(counts)
