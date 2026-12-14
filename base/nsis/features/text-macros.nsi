!include "LogicLib.nsh"

!macro MAX_VALUE out a b
  ${If} ${a} > ${b}
    StrCpy ${out} ${a}
  ${Else}
    StrCpy ${out} ${b}
  ${EndIf}
!macroend

Section "Test"
  !insertmacro MAX_VALUE $0 10 25
  !insertmacro MAX_VALUE $1 7 6
  DetailPrint "Max values: $0, $1"
SectionEnd
