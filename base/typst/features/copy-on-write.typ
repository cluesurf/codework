#let verify-copy-on-write() = {
  let original = (10, 20, 30)
  let copy = original
  // Assignment shares backing storage; writing clones lazily.
  copy.at(0) = 99
  (original: original, copy: copy)
}

#let state = verify-copy-on-write()
#assert.eq(state.original, (10, 20, 30))
#assert.eq(state.copy, (99, 20, 30))
