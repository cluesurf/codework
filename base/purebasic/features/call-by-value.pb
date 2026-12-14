EnableExplicit

Procedure.i AddTenLocally(amount.i)
  amount = amount + 10
  ProcedureReturn amount
EndProcedure

Define price.i = 50
Define updated.i = AddTenLocally(price)
Debug updated
Debug price
