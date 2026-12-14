; evalstring parses and evaluates a source string at runtime
let((expr result)
  expr = "6 * 7"
  result = evalstring(expr)
  printf("%d\n" result)
)
