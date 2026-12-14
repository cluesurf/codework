EnableExplicit

Procedure.s ClassifySign(n.i)
  If n > 0
    ProcedureReturn "positive"
  ElseIf n < 0
    ProcedureReturn "negative"
  Else
    ProcedureReturn "zero"
  EndIf
EndProcedure

Debug ClassifySign(7)
Debug ClassifySign(-3)
Debug ClassifySign(0)
