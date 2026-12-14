module demo.VariadicParameters

function sumAll = |values...| {
  var total = 0
  foreach v in values {
    total = total + v
  }
  return total
}

function main = |args| {
  println(sumAll(1, 2, 3, 4))
}
