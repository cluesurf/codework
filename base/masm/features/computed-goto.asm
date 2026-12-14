OPTION CASEMAP:NONE

.const
op_add   BYTE "add", 0
op_sub   BYTE "sub", 0
op_mul   BYTE "mul", 0
op_table QWORD OFFSET L1, OFFSET L2, OFFSET L3

.code
; eval_op(ecx = opcode in 1..3) -> pointer to "add", "sub", or "mul"
eval_op PROC
    dec ecx
    lea rdx, op_table
    jmp qword ptr [rdx + rcx * 8]
L1:
    lea rax, op_add
    ret
L2:
    lea rax, op_sub
    ret
L3:
    lea rax, op_mul
    ret
eval_op ENDP
END
