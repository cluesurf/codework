def block-scope-demo []: nothing -> list<int> {
  let total = 10
  let inner_total = (do {
    let total = 25
    $total
  })
  [$inner_total, $total]
}

print (block-scope-demo)
