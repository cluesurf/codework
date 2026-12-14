// Typst backs immutable/copy-on-write values with reference-counted storage.
#let run-lifecycle() = {
  let first = (label: "alpha", payload: range(8))
  let second = first
  first = none
  let still-alive = second.label
  second = none
  (still-alive: still-alive, cleared: second == none)
}

#let outcome = run-lifecycle()
#assert.eq(outcome.still-alive, "alpha")
#assert.eq(outcome.cleared, true)
