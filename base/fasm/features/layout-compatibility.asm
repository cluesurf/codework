format ELF64
public packet_header_layout

virtual at 0
    PacketHeader.tag    db ?
    PacketHeader.flags  db ?
    align 2
    PacketHeader.length dw ?
    align 2
    sizeof.PacketHeader = $
end virtual

assert sizeof.PacketHeader = 4
assert PacketHeader.tag = 0
assert PacketHeader.flags = 1
assert PacketHeader.length = 2

section '.text' executable
packet_header_layout:
    mov eax, sizeof.PacketHeader    ; 4 bytes
    mov ecx, PacketHeader.flags     ; offset 1
    mov edx, PacketHeader.length    ; offset 2
    ret
