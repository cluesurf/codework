#COMPILE EXE
#DIM ALL

DECLARE FUNCTION GlobalAlloc LIB "KERNEL32.DLL" ALIAS "GlobalAlloc" (BYVAL uFlags AS DWORD, BYVAL dwBytes AS DWORD) AS DWORD
DECLARE FUNCTION GlobalFree LIB "KERNEL32.DLL" ALIAS "GlobalFree" (BYVAL hMem AS DWORD) AS DWORD

FUNCTION PBMAIN() AS LONG
  LOCAL p AS LONG PTR
  LOCAL i, total AS LONG
  p = GlobalAlloc(&H40, 4 * SIZEOF(LONG))
  @p[0] = 5 : @p[1] = 10 : @p[2] = 15 : @p[3] = 20
  FOR i = 0 TO 3 : total = total + @p[i] : NEXT i
  GlobalFree p
  p = 0
  STDOUT FORMAT$(total)
END FUNCTION
