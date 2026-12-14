#COMPILE EXE
#DIM ALL

FUNCTION CircleArea(BYVAL radius AS DOUBLE) AS DOUBLE
  FUNCTION = 3.141592653589793# * radius * radius
END FUNCTION

FUNCTION PBMAIN() AS LONG
  LOCAL area, z, posInf, nanVal AS DOUBLE
  area = CircleArea(2.5#)
  z = 0.0#
  posInf = 1.0# / z
  nanVal = 0.0# / z
  STDOUT FORMAT$(area) & " inf=" & FORMAT$(posInf) & " nanEq=" & FORMAT$(nanVal = nanVal)
END FUNCTION
