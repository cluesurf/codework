; Postfix vs prefix increment and hardware @Rn+ auto-increment
.section .data
counter:
    .word 5

.section .text
.global increment_demo
increment_demo:
    mov.w &counter, r12        ; before = counter++ (5)
    inc.w &counter             ; counter becomes 6
    inc.w &counter             ; ++counter -> counter becomes 7
    mov.w &counter, r13        ; after = 7
    mov.w &counter, r14        ; final counter = 7
    ret
