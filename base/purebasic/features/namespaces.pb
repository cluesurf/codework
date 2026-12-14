EnableExplicit

DeclareModule Csv
  Declare.s Format(x.s)
EndDeclareModule
Module Csv
  Procedure.s Format(x.s)
    ProcedureReturn Chr(34) + x + Chr(34)
  EndProcedure
EndModule

DeclareModule Tsv
  Declare.s Format(x.s)
EndDeclareModule
Module Tsv
  Procedure.s Format(x.s)
    ProcedureReturn x + Chr(9)
  EndProcedure
EndModule

Debug Csv::Format("Ada")
Debug Tsv::Format("Ada")
