let middle = (triple: ('a, 'b, 'c)): 'b =>
  switch triple {
  | (_, y, _) => y
  }

let number = middle((1, 42, 9))
let letter = middle(("a", "b", "c"))

assert(number == 42)
assert(letter == "b")
Console.log((number, letter))
