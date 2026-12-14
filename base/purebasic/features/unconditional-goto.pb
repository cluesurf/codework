EnableExplicit

Procedure.s Process(ok1.i, ok2.i)
  Protected status.s = "started"
  If Not ok1 : Goto cleanup : EndIf
  status = "step1"
  If Not ok2 : Goto cleanup : EndIf
  status = "done"
cleanup:
  ProcedureReturn status + ":cleaned"
EndProcedure

Debug Process(#True, #False)
Debug Process(#True, #True)
