#let colors = (
  "red",
  "green",
  "blue",
)

#let join-two(
  first,
  second,
) = first + "-" + second

#assert.eq(colors.len(), 3)
#assert.eq(join-two("red", "blue",), "red-blue")
