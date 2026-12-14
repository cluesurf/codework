SET DECIMALS TO 15
? circleArea(2.5)  && 19.634954084936208
? 1.0 / 0.0        && overflow (displays as **** in VFP)
? 0.0 / 0.0        && indeterminate (displays as ****)

FUNCTION circleArea(radius)
  RETURN 3.141592653589793 * radius * radius
ENDFUNC
