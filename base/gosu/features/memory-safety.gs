// Bounds-checked unmodifiable view read before mutating owned list
uses java.util.Collections
uses java.util.List

function sumSlice(view : List<Integer>) : int {
  var total = 0
  for (value in view) {
    total += value
  }
  return total
}

var items = { 2, 4, 6 }
var total = sumSlice(Collections.unmodifiableList(items))
items.add(8)
print("sum=${total} len=${items.size()}")
