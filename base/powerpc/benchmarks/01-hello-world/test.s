.abiversion 2

.section .text
.globl _start
.type _start, @function
_start:
    bl hello_message
    mr 5, 4
    mr 4, 3
    li 3, 1
    li 0, 4
    sc

    li 3, 0
    li 0, 1
    sc
.size _start, .-_start
