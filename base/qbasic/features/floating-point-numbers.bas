DECLARE FUNCTION CircleArea# (radius AS DOUBLE)
PRINT CircleArea#(2.5#)
' IEEE-754 division by zero traps as error 11 in QBasic unless handled
ON ERROR GOTO DivZero
PRINT 1# / 0#
END

DivZero:
  PRINT "division-by-zero trapped (ERR="; ERR; ")"
  RESUME NEXT

FUNCTION CircleArea# (radius AS DOUBLE)
  CircleArea# = 3.141592653589793# * radius * radius
END FUNCTION
