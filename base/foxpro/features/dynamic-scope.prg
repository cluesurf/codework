PRIVATE scale
scale = 2
? scaled(4)        && 8
? withScaleTen(4)  && 40
? scaled(4)        && 8

FUNCTION scaled(value)
  RETURN value * scale
ENDFUNC

FUNCTION withScaleTen(value)
  PRIVATE scale
  scale = 10
  RETURN scaled(value)
ENDFUNC
