let secondValue = ((_, second): ('a, 'b)): 'b => second

let number = secondValue((10, 42))
let word = secondValue(("skip", "keep"))

assert(number == 42)
assert(word == "keep")
Console.log((number, word))
