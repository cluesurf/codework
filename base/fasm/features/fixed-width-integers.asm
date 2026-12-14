format ELF64
public fixed_width_sizes

section '.data' writeable
small   db 127
sizeof_small = $ - small

port    dw 65535
sizeof_port = $ - port

counter dq 1000000000000
sizeof_counter = $ - counter

section '.text' executable
fixed_width_sizes:
    mov eax, sizeof_small           ; 1 byte (Int8)
    mov ecx, sizeof_port            ; 2 bytes (UInt16)
    mov edx, sizeof_counter         ; 8 bytes (Int64)
    ret
