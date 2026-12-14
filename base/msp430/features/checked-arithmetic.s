; Checked 8-bit unsigned addition inspecting Carry flag in SR
.section .text
.global checked_add_u8
checked_add_u8:
    add.b r13, r12             ; (200,50)->250 C=0; (250,10)->4 C=1
    jc overflow_detected
    clr.w r13                  ; R13 = 0 (ok)
    ret
overflow_detected:
    mov.w #1, r13              ; R13 = 1 (overflow error)
    ret
