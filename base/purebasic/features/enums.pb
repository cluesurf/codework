EnableExplicit

Enumeration TrafficLight
  #LightRed
  #LightYellow
  #LightGreen
EndEnumeration

Procedure.i NextLight(light.i)
  Select light
    Case #LightRed    : ProcedureReturn #LightGreen
    Case #LightGreen  : ProcedureReturn #LightYellow
    Default           : ProcedureReturn #LightRed
  EndSelect
EndProcedure

Debug NextLight(#LightRed)
