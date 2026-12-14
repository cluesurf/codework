COMPILE_OPT idl2

; Backtick strings interpret escape sequences like \n, \t, \\, and \xXX,
; while double quotes inside backticks need no backslash escape.
greeting = `Hello, "world"\n`
quoted = "Hello, ""world""" + STRING(10B)

PRINT, greeting
PRINT, STRLEN(greeting), greeting EQ quoted
END
