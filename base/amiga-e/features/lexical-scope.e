DEF base = 10

PROC addBase(x) IS x + base

PROC caller()
  DEF base = 100
ENDPROC addBase(5)
