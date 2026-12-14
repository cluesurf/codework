format ELF64
public inspect_network_port

macro be16 value {
    db (value shr 8) and 0xFF, value and 0xFF
}

struc NetworkHeader port_value {
    .port be16 port_value
}

section '.rodata'
header NetworkHeader 0x1F90         ; 8080 stored big-endian as [0x1F, 0x90]

section '.text' executable
inspect_network_port:
    movzx eax, byte [header.port]       ; 0x1F
    movzx edx, byte [header.port + 1]   ; 0x90
    ret
