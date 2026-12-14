; Conditional expression evaluates directly into a binding
let((n label)
  n = 7
  label = if(mod(n 2) == 0 then "even" else "odd")
  printf("%s\n" label)
)
