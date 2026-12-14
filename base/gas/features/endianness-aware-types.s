.bss
network_header:
    .skip 2

.text
.globl write_big_endian_port
write_big_endian_port:
    movw $0x1F90, %ax
    rolw $8, %ax
    movw %ax, network_header(%rip)
    movzbl network_header(%rip), %eax
    movzbl network_header + 1(%rip), %edx
    ret
