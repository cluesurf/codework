#Requires AutoHotkey v2.0

greeting := "Hello, `"world`"`n"
hasQuote := InStr(greeting, '"') > 0
endsWithNewline := SubStr(greeting, -1) == "`n"
length := StrLen(greeting) ; 15
