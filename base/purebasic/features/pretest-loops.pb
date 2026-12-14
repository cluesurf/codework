EnableExplicit

Procedure.i Halvings(n.i)
  Protected steps.i = 0
  While n > 1
    n / 2
    steps + 1
  Wend
  ProcedureReturn steps
EndProcedure

Debug Halvings(1)
Debug Halvings(16)
