#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  LOCAL maskA, maskB AS LONG
  maskA = &B1100
  maskB = &B1010
  STDOUT FORMAT$(maskA AND maskB) & " " & _
         FORMAT$(maskA OR maskB) & " " & _
         FORMAT$(maskA XOR maskB) & " " & _
         FORMAT$((NOT maskA) AND &B1111)
END FUNCTION
