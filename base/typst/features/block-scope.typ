#let block-scope-demo() = {
  let total = 10
  let inner-total = {
    let total = 25
    total
  }
  (inner-total, total)
}

#assert.eq(block-scope-demo(), (25, 10))
