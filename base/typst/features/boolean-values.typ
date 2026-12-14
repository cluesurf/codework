#let is-ready = true
#let has-error = false

#assert.eq(is-ready and not has-error, true)
#assert.eq(not is-ready or has-error, false)
#assert.eq(false or (3 > 5), false)
#assert.eq(type(is-ready) == bool, true)
// Integers such as `1` are rejected where a `bool` is required.
