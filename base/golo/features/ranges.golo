module demo.Ranges

function main = |args| {
  let progression = range(2, 11): incrementBy(2)
  var total = 0
  foreach n in progression {
    total = total + n
  }
  println(total)
}
