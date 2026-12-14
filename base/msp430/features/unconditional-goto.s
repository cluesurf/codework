; process(R12 = ok1, R13 = ok2) jumps to shared cleanup label
.section .text
.global process
process:
    clr.w r14                  ; status = 0 (failed)
    tst.w r12
    jz cleanup
    tst.w r13
    jz cleanup
    mov.w #1, r14              ; both steps succeeded
    jmp cleanup                ; unconditional transfer
cleanup:
    call #release_resources
    mov.w r14, r12
    ret
