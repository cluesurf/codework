!include "LogicLib.nsh"

Function ClassifySign
  Pop $0
  ${If} $0 > 0
    Push "positive"
  ${ElseIf} $0 < 0
    Push "negative"
  ${Else}
    Push "zero"
  ${EndIf}
FunctionEnd
