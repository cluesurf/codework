!include "LogicLib.nsh"
Var log

Function RecordSign
  Pop $0
  ${If} $0 > 0
    StrCpy $log "$log pos"
  ${ElseIf} $0 == 0
    StrCpy $log "$log zero"
  ${Else}
    StrCpy $log "$log neg"
  ${EndIf}
FunctionEnd
