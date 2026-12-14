# PowerPC C ABI: integer arguments in r3, r4 and return value in r3
.globl add_integers
.type add_integers, @function
add_integers:
    add 3, 3, 4
    blr

.globl call_c_abi_example
call_c_abi_example:
    mflr 0
    std 0, 16(1)
    stdu 1, -32(1)
    li 3, 19
    li 4, 23
    bl add_integers
    addi 1, 1, 32
    ld 0, 16(1)
    mtlr 0
    blr
