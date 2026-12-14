; Workaround: 32-bit MASM PROTO and INVOKE enforce argument counts and widths.
.386
.model flat, c

lineTotal PROTO C unitPrice:SDWORD, quantity:SDWORD

.code
lineTotal PROC C unitPrice:SDWORD, quantity:SDWORD
    mov eax, unitPrice
    imul eax, quantity
    ret
lineTotal ENDP

runLineTotal PROC C
    INVOKE lineTotal, 15, 3     ; returns 45; wrong arity or width fails assembly
    ret
runLineTotal ENDP
END
