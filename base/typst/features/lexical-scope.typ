#let base = 10

#let add-base(value) = value + base

#let call-with-shadowed-base() = {
  let base = 100
  add-base(5)
}

#assert.eq(call-with-shadowed-base(), 15)
