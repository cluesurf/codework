PROC divmod(dividend, divisor)
  DEF q, r
  q := dividend / divisor
  r := Mod(dividend, divisor)
ENDPROC q, r

PROC main()
  DEF q, r
  q, r := divmod(17, 5)
  WriteF('q=\d r=\d\n', q, r)
ENDPROC
