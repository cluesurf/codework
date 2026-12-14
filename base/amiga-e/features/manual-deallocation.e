PROC sumAndFree()
  DEF ptr:PTR TO LONG, sum
  NEW ptr[4]
  ptr[0] := 5; ptr[1] := 10; ptr[2] := 15; ptr[3] := 20
  sum := ptr[0] + ptr[1] + ptr[2] + ptr[3]
  END ptr[4]
  ptr := NIL
ENDPROC sum
