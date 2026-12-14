; Doubles the integer argument passed on the NSIS stack.
Function DoubleValue
  Pop $0
  IntOp $0 $0 * 2 ; multiply input by 2
  Push $0
FunctionEnd
