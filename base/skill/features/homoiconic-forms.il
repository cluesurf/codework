; Manipulate an expression list with car/cdr/cons and evaluate it
let((form transformed)
  form = '(plus 2 3)
  printf("op=%L\n" car(form))
  transformed = cons('times cdr(form))
  printf("result=%d\n" eval(transformed))
)
