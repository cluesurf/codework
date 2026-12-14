PROC halvings(n)
  DEF steps = 0
  WHILE n > 1
    n := n / 2
    steps++
  ENDWHILE
ENDPROC steps
