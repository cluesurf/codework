.rodata
values:
    .word 10, 20, 30, 40
.text
.global pointer_offset_demo
// Returns *(ptr + 2) = 30 in w0 and (ptr + 3) - ptr = 3 in x1
pointer_offset_demo:
    adr x2, values
    add x3, x2, #(2 * 4)
    ldr w0, [x3]
    add x4, x2, #(3 * 4)
    sub x1, x4, x2
    lsr x1, x1, #2
    ret
