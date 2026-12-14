PROC mutateViaPointer()
  DEF count = 10, ptr:PTR TO LONG
  ptr := {count}
  ptr[0] := 25
ENDPROC count
