EnableExplicit

Procedure.i LineTotal(unitPrice.i, quantity.i)
  ProcedureReturn unitPrice * quantity
EndProcedure

Debug LineTotal(15, 3)
