module demo.MemorySafety

import java.util.Collections

function sumView = |slice| {
  var total = 0
  foreach n in slice { total = total + n }
  return total
}

function main = |args| {
  let values = vector[10, 20, 30]
  let total = sumView(Collections.unmodifiableList(values))
  values: add(40)
  println([total, values: size()])
}
