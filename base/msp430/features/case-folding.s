; TI MSP430 case-insensitive mnemonics, registers, and folded symbols
.section .data
TotalCount:
    .word 0

.section .text
.global bump_total
bump_total:
    INC.W &totalcount          ; TotalCount = 1
    inc.w &TOTALCOUNT          ; TotalCount = 2
    MOV.W &TotalCount, R12     ; return 2 in r12
    RET
