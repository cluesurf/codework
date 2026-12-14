!include "LogicLib.nsh"

Function FirstEven
  Pop $0
  IntOp $1 $0 % 2
  ${If} $1 == 0
    Push $0
    Return
  ${EndIf}
  Pop $0
  IntOp $1 $0 % 2
  ${If} $1 == 0
    Push $0
    Return
  ${EndIf}
  Push -1
FunctionEnd
