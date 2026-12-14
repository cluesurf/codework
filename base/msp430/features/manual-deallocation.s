; Allocate 4 words on heap, sum to 50, free block, clear pointer
.extern malloc
.extern free
.section .text
.global sum_heap_array
sum_heap_array:
    push.w r10
    push.w r11
    mov.w #8, r12              ; 4 * 2 bytes
    call #malloc
    mov.w r12, r11             ; save heap pointer
    mov.w #5, 0(r11)
    mov.w #10, 2(r11)
    mov.w #15, 4(r11)
    mov.w #20, 6(r11)
    mov.w 0(r11), r10
    add.w 2(r11), r10
    add.w 4(r11), r10
    add.w 6(r11), r10          ; r10 = 50
    mov.w r11, r12
    call #free                 ; release heap memory
    clr.w r11                  ; ptr = null
    mov.w r10, r12
    pop.w r11
    pop.w r10
    ret
