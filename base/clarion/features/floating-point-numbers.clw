  PROGRAM
  MAP
CircleArea PROCEDURE(REAL radius),REAL
  END
area     REAL
zeroVal  REAL(0.0)

  CODE
  area = CircleArea(2.5)
  MESSAGE('Area=' & area & ' Inf=' & (1.0 / zeroVal) & ' NaN=' & (zeroVal / zeroVal))

CircleArea PROCEDURE(REAL radius)
  CODE
  RETURN 3.141592653589793 * radius * radius
