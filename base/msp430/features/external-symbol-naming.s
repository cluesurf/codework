; Export binary linker symbol math_sum_v1 directly
.section .text
.global math_sum_v1
.type math_sum_v1, @function
math_sum_v1:
    add.w r14, r12             ; 32-bit sum low word
    addc.w r15, r13            ; 32-bit sum high word
    ret                        ; math_sum_v1(11, 9) -> 20
