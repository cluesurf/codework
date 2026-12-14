module demo.Continue

function sumPositive = |items| {
  var total = 0
  foreach item in items {
    if item < 0 {
      continue
    }
    total = total + item
  }
  return total
}

function main = |args| {
  println(sumPositive(list[3, -1, 4, -2, 5]))
}
