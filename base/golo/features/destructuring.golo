module demo.Destructuring

struct Point = { x, y }

function main = |args| {
  let x, y = Point(3, 4)
  let name, score = ["Ada", 42]
  println([x, y, name, score])
}
