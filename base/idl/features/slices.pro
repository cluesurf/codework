COMPILE_OPT idl2

items = [10L, 20L, 30L, 40L, 50L]
; IDL subscript ranges [start:stop] are inclusive on both endpoints.
middle = items[1:3]

PRINT, TOTAL(middle, /INTEGER)
END
