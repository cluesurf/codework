format ELF64
public boot_magic
public read_boot_magic

section '.boot_header' readable align 4
boot_magic dd 0xCAFEBABE

section '.text' executable
read_boot_magic:
    mov eax, dword [boot_magic]
    ret
