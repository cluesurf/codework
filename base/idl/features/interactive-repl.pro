; Interactive IDL REPL session:
;   IDL> x = 21
;   IDL> print, x * 2
;         42
COMPILE_OPT idl2
ok1 = EXECUTE('x = 21L')
ok2 = EXECUTE('result = x * 2L')
PRINT, result
END
