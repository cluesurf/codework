type point = {
  x: int,
  y: int,
}

let {x, y} = {x: 3, y: 4}
let (name, score) = ("Ada", 42)

assert(x == 3 && y == 4)
assert(name == "Ada" && score == 42)
Console.log((x, y, name, score))
