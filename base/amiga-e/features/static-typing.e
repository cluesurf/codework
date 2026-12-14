PROC lineTotal(unitPrice:LONG, quantity:LONG)
ENDPROC unitPrice * quantity

PROC main()
  DEF total:LONG
  total := lineTotal(15, 3)
  WriteF('\d\n', total)
ENDPROC
