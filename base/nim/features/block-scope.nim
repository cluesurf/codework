proc blockScopeDemo(): (int, int) =
  let total = 10
  var innerTotal = 0
  block:
    let total = 25
    innerTotal = total
  (innerTotal, total)

echo blockScopeDemo()
