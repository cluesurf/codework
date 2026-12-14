.section .boot_header,"a",@progbits
.balign 4
.globl boot_magic
boot_magic:
    .long 0xCAFEBABE

.section .text
.globl read_boot_magic
read_boot_magic:
    movl boot_magic(%rip), %eax
    ret
