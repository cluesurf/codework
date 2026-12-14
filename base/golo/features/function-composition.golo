module demo.FunctionComposition

function increment = |x| -> x + 1
function square = |x| -> x * x

function main = |args| {
  let incThenSquare = ^increment: andThen(^square)
  println(incThenSquare(4))
}
