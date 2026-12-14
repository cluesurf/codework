PROC countDigits(n)
  DEF digits = 0
  REPEAT
    n := n / 10
    digits++
  UNTIL n = 0
ENDPROC digits
