OPTION CASEMAP:NONE
OPTION NOKEYWORD:<length>

PacketHeader STRUCT
    tag    BYTE ?               ; offset 0
    flags  BYTE ?               ; offset 1
    length WORD ?               ; offset 2
PacketHeader ENDS

.code
; Returns SIZEOF (4) in eax and offsets (0, 1, 2) in edx, r8d, r9d.
verifyPacketLayout PROC
    mov eax, SIZEOF PacketHeader
    mov edx, PacketHeader.tag
    mov r8d, PacketHeader.flags
    mov r9d, PacketHeader.length
    ret
verifyPacketLayout ENDP
END
