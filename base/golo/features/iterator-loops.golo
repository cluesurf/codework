module demo.IteratorLoops

function main = |args| {
  let words = list["ant", "bear", "cat"]
  var total = 0
  foreach word in words {
    total = total + word: length()
  }
  println(total)
}
