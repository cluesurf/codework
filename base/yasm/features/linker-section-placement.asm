BITS 64
section .boot_header align=4
global boot_magic
boot_magic:
    dd 0xCAFEBABE
