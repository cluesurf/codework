LOCAL greeting
greeting = 'Hello, "world"' + CHR(10)
? LEN(greeting)                 && 15
? RIGHT(greeting, 1) = CHR(10)  && .T.
? AT('"world"', greeting) > 0   && .T.
