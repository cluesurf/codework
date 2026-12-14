EnableExplicit

Procedure.i CountDigits(n.i)
  Protected digits.i = 0
  Repeat
    n / 10
    digits + 1
  Until n = 0
  ProcedureReturn digits
EndProcedure

Debug CountDigits(0)
Debug CountDigits(4096)
