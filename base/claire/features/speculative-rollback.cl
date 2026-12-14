Counter <: object(total:integer = 10)
store(total)

[speculate(c:Counter) : integer ->
  choice(),
  c.total :+ 5,
  if (c.total > 12) backtrack(),
  c.total] // rolls back to 10
