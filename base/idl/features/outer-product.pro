COMPILE_OPT idl2

a = [1L, 2L, 3L]
b = [10L, 20L, 30L]

; In IDL's column-major layout, a ## b yields rows [10,20,30], [20,40,60], [30,60,90].
table = a ## b
PRINT, table
END
