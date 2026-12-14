format ELF64
public embedded_version

section '.rodata'
version_data:
    file 'version.txt'
version_len = $ - version_data
    db 0

section '.text' executable
embedded_version:
    lea rax, [version_data]         ; baked-in "1.4.0" bytes, zero runtime I/O
    mov edx, version_len
    ret
