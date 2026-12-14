EnableExplicit

#MAX_RETRIES = 3

Procedure.i TotalAttempts(extra.i)
  ProcedureReturn #MAX_RETRIES + extra
EndProcedure

Debug TotalAttempts(2)
