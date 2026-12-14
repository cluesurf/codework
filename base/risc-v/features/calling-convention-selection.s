.section .text
.globl add_integers
.type add_integers, @function
add_integers:
    addw a0, a0, a1       # RISC-V C ABI: a0, a1 -> a0
    ret

.globl invoke_c_abi
invoke_c_abi:
    la t0, add_integers
    li a0, 19
    li a1, 23
    jr t0                 # tail-call through C-ABI pointer -> 42
