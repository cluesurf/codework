; Compile with: pbcompiler multiply.pb --dll -e libmultiply.so
EnableExplicit

ProcedureCDLL.l multiplyValues(a.l, b.l)
  ProcedureReturn a * b
EndProcedure
