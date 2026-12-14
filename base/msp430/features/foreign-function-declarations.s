; Declare and call external libc abs(int) on -42 and 17
.extern abs

.section .text
.global call_libc_abs
call_libc_abs:
    push.w r10
    mov.w #-42, r12
    call #abs                  ; R12 = 42
    mov.w r12, r10
    mov.w #17, r12
    call #abs                  ; R12 = 17
    mov.w r12, r13
    mov.w r10, r12             ; return (42, 17)
    pop.w r10
    ret
