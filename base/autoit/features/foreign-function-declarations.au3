Local $r1 = DllCall("msvcrt.dll", "int:cdecl", "abs", "int", -42)
Local $r2 = DllCall("msvcrt.dll", "int:cdecl", "abs", "int", 17)
ConsoleWrite($r1[0] & ", " & $r2[0] & @CRLF) ; 42, 17
