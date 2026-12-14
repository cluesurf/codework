Function Process
  Pop $1
  Pop $0
  StrCmp $0 "0" cleanup
  StrCmp $1 "0" cleanup
  DetailPrint "Both steps succeeded"
cleanup:
  DetailPrint "Cleanup executed once"
FunctionEnd
