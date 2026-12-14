let blockScopeDemo = (): (int, int) => {
  let total = 10
  let innerTotal = {
    let total = 25
    total
  }
  (innerTotal, total)
}

let pair = blockScopeDemo()
assert(pair == (25, 10))
Console.log(pair)
