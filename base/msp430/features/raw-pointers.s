; Modify local stack variable count through raw address in R13
.section .text
.global write_via_ptr
write_via_ptr:
    sub.w #2, sp               ; allocate local count on stack
    mov.w #10, 0(sp)           ; count = 10
    mov.w sp, r13              ; ptr = &count
    mov.w #25, 0(r13)          ; *ptr = 25
    mov.w 0(sp), r12           ; read back count -> 25
    add.w #2, sp
    ret
