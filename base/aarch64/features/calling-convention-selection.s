.text
.global add_integers
// AAPCS64 C calling convention: w0 = left, w1 = right -> w0 = sum
add_integers:
    add w0, w0, w1
    ret
.global call_c_abi
call_c_abi:
    stp x29, x30, [sp, #-16]!
    mov w0, #19
    mov w1, #23
    bl add_integers
    ldp x29, x30, [sp], #16
    ret
