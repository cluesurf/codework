#let split-sequence(items) = {
  let (head, ..tail) = items
  (head: head, tail: tail)
}

#let first-result = split-sequence((10, 20, 30, 40))
#let single-result = split-sequence((7,))

#assert.eq(first-result, (head: 10, tail: (20, 30, 40)))
#assert.eq(single-result, (head: 7, tail: ()))
