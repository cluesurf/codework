// `none` is Typst's unique single-inhabitant unit value.
#let record-ping() = none

#let verify-unit() = {
  let done = record-ping()
  done == none and type(done) == type(none)
}

#assert.eq(verify-unit(), true)
