module demo.FirstClassFunctions

function addOne = |x| -> x + 1
function square = |x| -> x * x

function main = |args| {
  let ops = list[^addOne, ^square]
  var value = 3
  foreach op in ops {
    value = op(value)
  }
  println(value)
}
