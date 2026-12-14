// Typst values mutate locally without aliasing across bindings.
#let swap-and-scale(left, right, factor) = {
  let next-left = right * factor
  let next-right = left * factor
  (next-left, next-right)
}

#let run() = {
  let first = 2
  let second = 5
  (first, second) = swap-and-scale(first, second, 10)
  (first, second)
}

#assert.eq(run(), (50, 20))
