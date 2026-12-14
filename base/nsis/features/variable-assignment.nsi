Var score

Section "Assignment"
  StrCpy $score 10
  IntOp $score $score + 15
  StrCpy $score 40
  DetailPrint "Final score: $score"
SectionEnd
