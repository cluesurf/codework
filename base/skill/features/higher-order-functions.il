; Apply a unary function twice to an initial value
procedure(applyTwice(fn value)
  funcall(fn funcall(fn value))
)

printf("%d\n" applyTwice(lambda((x) x + 3) 4))
