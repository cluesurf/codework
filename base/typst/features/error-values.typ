#let divide-value(numerator, divisor) = {
  if divisor == 0 { (error: "#DIV/0!") } else { numerator / divisor }
}

#let add-value(left, right) = {
  if type(left) == dictionary and "error" in left { return left }
  if type(right) == dictionary and "error" in right { return right }
  left + right
}

#let evaluate(divisor) = add-value(divide-value(10, divisor), 5)

#assert.eq(evaluate(5), 7.0)
#assert.eq(evaluate(0), (error: "#DIV/0!"))
