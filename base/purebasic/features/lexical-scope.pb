EnableExplicit

Global base.i = 10

Procedure.i AddBase(x.i)
  ProcedureReturn x + base
EndProcedure

Procedure.i Caller()
  Protected base.i = 100
  ProcedureReturn AddBase(5)
EndProcedure

Debug Caller()
