#let parse-and-double() = {
  let value = "42"
  let value = int(value)
  let value = value * 2
  value
}

#assert.eq(parse-and-double(), 84)
