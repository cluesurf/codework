module demo.BlockScope

function inspectScopes = || {
  let total = 10
  var innerTotal = 0
  if true {
    let total = 25
    innerTotal = total
  }
  return [innerTotal, total]
}

function main = |args| {
  println(inspectScopes())
}
