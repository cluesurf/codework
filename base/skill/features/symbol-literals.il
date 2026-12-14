; Interned symbol literals compared by constant-time identity with eq
let((left right paused)
  left = 'ready
  right = 'ready
  paused = 'paused
  printf("same=%L diff=%L\n" eq(left right) eq(left paused))
)
