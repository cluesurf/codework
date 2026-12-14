OBJECT int64
  hi:LONG
  lo:LONG
ENDOBJECT

PROC reportSizes()
  DEF small:CHAR, port:INT, counter:int64
  small := 127
  port := 65535
  counter.hi := 232
  counter.lo := 3567587328
ENDPROC SIZEOF CHAR, SIZEOF INT, SIZEOF int64
