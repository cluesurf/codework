let address = `Line 1
Line 2`

let lines = address->String.split("\n")

assert(Array.length(lines) == 2)
assert(lines->Array.get(0) == Some("Line 1"))
assert(lines->Array.get(1) == Some("Line 2"))
Console.log(Array.length(lines))
