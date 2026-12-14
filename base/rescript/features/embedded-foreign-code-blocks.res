// Embed a verbatim JavaScript function behind a statically typed ReScript boundary.
let addFast: (int, int) => int = %raw(`
  function (a, b) {
    return a + b;
  }
`)

let first = addFast(7, 5)
let second = addFast(-3, 9)
assert(first == 12)
assert(second == 6)
Console.log((first, second))
