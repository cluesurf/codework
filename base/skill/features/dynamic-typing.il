; Dynamic type tags live on values rather than variable bindings
let((slot numSum strLen)
  slot = 10
  numSum = slot + 5
  slot = "ten"
  strLen = strlen(slot)
  printf("sum=%d len=%d\n" numSum strLen)
)
