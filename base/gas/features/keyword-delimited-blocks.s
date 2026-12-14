.macro classify_sign label, n
\label:
.if \n > 0
    .asciz "positive"
.elseif \n < 0
    .asciz "negative"
.else
    .asciz "zero"
.endif
.endm

.section .rodata
classify_sign sign_pos, 5
classify_sign sign_neg, -2
classify_sign sign_zero, 0
