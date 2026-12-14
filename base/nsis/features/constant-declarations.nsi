!define MAX_RETRIES 3

Function TotalAttempts
  Pop $0
  IntOp $0 ${MAX_RETRIES} + $0
  Push $0
FunctionEnd

Section "Test"
  Push 2
  Call TotalAttempts
  Pop $0
  DetailPrint "Attempts: $0"
SectionEnd
