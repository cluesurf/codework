type point = {
  x: int,
  y: int,
}

let manhattan = ({x, y}: point): int => {
  let absX = x < 0 ? -x : x
  let absY = y < 0 ? -y : y
  absX + absY
}

assert(manhattan({x: -3, y: 4}) == 7)
assert(manhattan({x: 0, y: 5}) == 5)
Console.log((manhattan({x: -3, y: 4}), manhattan({x: 0, y: 5})))
