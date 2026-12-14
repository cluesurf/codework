; Store functions in a list and apply each sequentially to 3
procedure(addOne(x) x + 1)
procedure(square(x) x * x)

let((ops value)
  ops = list('addOne 'square)
  value = 3
  foreach(fn ops
    value = funcall(fn value)
  )
  printf("%d\n" value)
)
