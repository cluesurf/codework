Var TotalCount

Section "CaseFolding"
  StrCpy $TotalCount 0
  IntOp $totalcount $totalcount + 1
  IntOp $totalcount $totalcount + 1
  DetailPrint "Count: $TOTALCOUNT"
SectionEnd
