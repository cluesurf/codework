EnableExplicit

Procedure.s Greet(name.s, punctuation.s = "!")
  ProcedureReturn "Hello, " + name + punctuation
EndProcedure

Debug Greet("Ada")
Debug Greet("Ada", "?")
