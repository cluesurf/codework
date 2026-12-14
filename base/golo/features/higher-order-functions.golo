module demo.HigherOrderFunctions

function applyTwice = |fn, value| -> fn(fn(value))

function main = |args| {
  let result = applyTwice(|x| -> x + 3, 4)
  println(result)
}
