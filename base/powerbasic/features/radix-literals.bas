#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  LOCAL binVal, octVal, hexVal AS LONG
  binVal = &B101010
  octVal = &O52
  hexVal = &H2A
  STDOUT FORMAT$(binVal) & " equal=" & FORMAT$(binVal = octVal AND octVal = hexVal)
END FUNCTION
