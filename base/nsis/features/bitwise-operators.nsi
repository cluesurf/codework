Section "Bitwise"
  StrCpy $0 12 ; 0b1100
  StrCpy $1 10 ; 0b1010
  IntOp $2 $0 & $1
  IntOp $3 $0 | $1
  IntOp $4 $0 ^ $1
  IntOp $5 $0 ^ 15
  DetailPrint "AND=$2 OR=$3 XOR=$4 NOT4=$5"
SectionEnd
