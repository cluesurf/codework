Var count
!define SCORES_LEN 2
!define META_ACTIVE 1

Section "Sigils"
  StrCpy $count 2
  IntOp $0 $count + ${SCORES_LEN}
  DetailPrint "Combined: $0 (active=${META_ACTIVE})"
SectionEnd
