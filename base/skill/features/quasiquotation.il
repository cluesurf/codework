; Backquote keeps structure literal while comma splices scale
let((scale x form)
  scale = 3
  x = 5
  form = `(times ,scale x)
  printf("form=%L value=%d\n" form eval(form))
)
