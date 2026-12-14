; Bitwise AND, OR (bis), XOR, and 4-bit masked NOT on 0b1100 and 0b1010
.section .text
.global bitwise_demo
bitwise_demo:
    mov.w #0b1100, r12
    and.w #0b1010, r12         ; AND -> 0b1000 (8)
    mov.w #0b1100, r13
    bis.w #0b1010, r13         ; OR  -> 0b1110 (14)
    mov.w #0b1100, r14
    xor.w #0b1010, r14         ; XOR -> 0b0110 (6)
    mov.w #0b1100, r15
    inv.w r15
    and.w #0b1111, r15         ; 4-bit NOT -> 0b0011 (3)
    ret
