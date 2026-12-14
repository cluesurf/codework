  PROGRAM
  MAP
  END
IntBlock GROUP,TYPE
values     LONG,DIM(4)
         END
buf   &IntBlock
i     LONG
total LONG(0)

  CODE
  buf &= NEW(IntBlock)
  buf.values[1] = 5; buf.values[2] = 10; buf.values[3] = 15; buf.values[4] = 20
  LOOP i = 1 TO 4
    total += buf.values[i]
  END
  DISPOSE(buf)
  buf &= NULL
  MESSAGE(total)
