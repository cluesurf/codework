EnableExplicit

Interface Greeter
  Greet.s(name.s)
EndInterface

Structure FriendlyGreeterObj
  *vtable
EndStructure

Procedure.s FriendlyGreeter_Greet(*self.FriendlyGreeterObj, name.s)
  ProcedureReturn "Hello, " + name + "!"
EndProcedure

DataSection
  FriendlyVTable: : Data.i @FriendlyGreeter_Greet()
EndDataSection

Define obj.FriendlyGreeterObj : obj\vtable = ?FriendlyVTable
Define *g.Greeter = @obj
Debug *g\Greet("Ada")
