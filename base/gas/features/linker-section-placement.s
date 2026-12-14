.section .boot_header, "a", @progbits
.balign 4
.globl boot_magic
boot_magic:
    .long 0xCAFEBABE
