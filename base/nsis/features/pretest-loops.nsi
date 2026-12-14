!include "LogicLib.nsh"

Function Halvings
  Pop $0
  StrCpy $1 0
  ${While} $0 > 1
    IntOp $0 $0 / 2
    IntOp $1 $1 + 1
  ${EndWhile}
  Push $1
FunctionEnd
