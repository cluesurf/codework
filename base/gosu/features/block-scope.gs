var total = 10

function blockScopeDemo() : List<Integer> {
  var innerTotal = 0
  {
    var total = 25
    innerTotal = total
  }
  return {innerTotal, total}
}

print(blockScopeDemo())
