section .boot_header alloc noexec nowrite align=4
    global BOOT_MAGIC
BOOT_MAGIC:
    dd 0xCAFEBABE

section .text
    global read_boot_magic

read_boot_magic:
    mov eax, [rel BOOT_MAGIC]
    ret
