EnableExplicit

Procedure.d CircleArea(radius.d)
  ProcedureReturn 3.141592653589793 * radius * radius
EndProcedure

Define infVal.d = Infinity()
Define nanVal.d = NaN()
Debug CircleArea(2.5)
Debug IsInfinity(infVal)
Debug IsNAN(nanVal)
