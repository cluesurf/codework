#let add-one(value) = value + 1
#let square(value) = value * value

#let apply-all(operations, initial) = {
  let current = initial
  for operation in operations {
    current = operation(current)
  }
  current
}

#let pipeline = (add-one, square)
#assert.eq(apply-all(pipeline, 3), 16)
