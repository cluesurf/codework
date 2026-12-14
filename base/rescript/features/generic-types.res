let firstOrDefault = (items: array<'a>, fallback: 'a): 'a =>
  switch items->Array.get(0) {
  | Some(first) => first
  | None => fallback
  }

let firstNumber = firstOrDefault([10, 20], 0)
let firstWord = firstOrDefault([], "none")

assert(firstNumber == 10)
assert(firstWord == "none")
Console.log((firstNumber, firstWord))
