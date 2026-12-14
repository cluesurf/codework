Local $isReady = True
Local $hasError = False
ConsoleWrite(($isReady And Not $hasError) & @CRLF) ; True
ConsoleWrite((Not $isReady Or $hasError) & @CRLF)  ; False
ConsoleWrite(IsBool(True) & ", " & IsBool(1) & @CRLF)
