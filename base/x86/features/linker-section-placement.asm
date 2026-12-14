section .boot_header align=4
    global boot_magic
boot_magic:
    dd 0xCAFEBABE

section .text
read_boot_magic:
    mov eax, [boot_magic]
    ret
