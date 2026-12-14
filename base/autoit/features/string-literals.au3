Local $greeting = "Hello, ""world""" & @LF
ConsoleWrite(StringLen($greeting) & @CRLF)
ConsoleWrite((StringRight($greeting, 1) = @LF) & @CRLF)
