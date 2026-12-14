; Single quote suppresses evaluation and preserves the syntax list
let((form)
  form = '(plus 1 2)
  printf("len=%d head=%L\n" length(form) car(form))
)
