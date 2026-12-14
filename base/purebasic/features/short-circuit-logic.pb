EnableExplicit

Global probeCount.i = 0

Procedure.i ProbeSideEffect()
  probeCount + 1
  ProcedureReturn #True
EndProcedure

Procedure.i SafeDivides(divisor.i, dividend.i)
  ProcedureReturn Bool(divisor <> 0 And (dividend % divisor = 0))
EndProcedure

Debug SafeDivides(0, 10)
Debug Bool(#True Or ProbeSideEffect())
Debug probeCount
