; Pointer offset and difference on 16-bit word array
.section .data
values:
    .word 10, 20, 30, 40

.section .text
.global ptr_math
ptr_math:
    mov.w #values, r14         ; ptr = &values[0]
    mov.w r14, r15
    add.w #4, r15              ; ptr + 2 elements (2 * 2 bytes)
    mov.w @r15, r12            ; *(ptr + 2) -> 30
    mov.w r14, r13
    add.w #6, r13              ; ptr + 3 elements
    sub.w r14, r13             ; byte difference = 6
    rra.w r13                  ; divide by sizeof(word) -> 3
    ret
