DECLARE FUNCTION WalkDistance$ (meters AS DOUBLE)
DIM steps AS INTEGER
steps = 5
' QBasic widens INTEGER to DOUBLE automatically at the call site
PRINT WalkDistance$(steps)
END

FUNCTION WalkDistance$ (meters AS DOUBLE)
  WalkDistance$ = LTRIM$(STR$(meters)) + "m"
END FUNCTION
