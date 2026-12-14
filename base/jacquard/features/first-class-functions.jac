addOne(x) = x + 1
square(x) = x * x

apply-pipeline(value) = {
  let ops = [addOne, square]
  list.fold(fn(acc, op) -> op(acc), value, ops)
}

result = apply-pipeline(3)
