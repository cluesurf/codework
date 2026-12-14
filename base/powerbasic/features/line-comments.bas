#COMPILE EXE
#DIM ALL

' Doubles the supplied integer value
FUNCTION DoubleValue(BYVAL n AS LONG) AS LONG
  FUNCTION = 2 * n ' multiply input by 2
END FUNCTION

FUNCTION PBMAIN() AS LONG
  STDOUT FORMAT$(DoubleValue(7))
END FUNCTION
