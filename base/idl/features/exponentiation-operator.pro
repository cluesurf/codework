COMPILE_OPT idl2

; IDL's ^ operator binds tighter than unary minus (-2^2 == -4) and
; associates left-to-right unless parenthesized for right-association.
right_assoc = 2L ^ (3L ^ 2L)
power_81 = 3L ^ 4L
negated_square = -2L ^ 2L

PRINT, right_assoc, power_81, negated_square
END
