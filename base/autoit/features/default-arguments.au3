Func Greet($name, $punctuation = "!")
    Return "Hello, " & $name & $punctuation
EndFunc

ConsoleWrite(Greet("Ada") & @CRLF)      ; Hello, Ada!
ConsoleWrite(Greet("Ada", "?") & @CRLF) ; Hello, Ada?
