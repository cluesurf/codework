struc PacketHeader
    .tag:    resb 1
    .flags:  resb 1
    .length: resw 1
endstruc

section .text
global packet_layout
packet_layout:
    mov eax, PacketHeader_size
    mov edx, PacketHeader.length
    ret
