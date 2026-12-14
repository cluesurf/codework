BITS 64
struc PacketHeader
    .tag:    resb 1
    .flags:  resb 1
    .length: resw 1
endstruc

section .text
global packet_layout_info
packet_layout_info:
    mov eax, PacketHeader_size
    mov ecx, PacketHeader.flags
    mov edx, PacketHeader.length
    ret
