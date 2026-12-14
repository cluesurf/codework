let colors = [
  "red",
  "green",
  "blue",
]

let joinTwo = (
  first: string,
  second: string,
): string => `${first}-${second}`

let pair = joinTwo(
  "red",
  "blue",
)

assert(Array.length(colors) == 3)
assert(pair == "red-blue")
Console.log((Array.length(colors), pair))
