OPTION CASEMAP:NONE

PacketFlags RECORD version:3, priority:2, active:1

.data
flags PacketFlags <5, 3, 1>

.code
; Extracts version (5) in eax, priority (3) in edx, active (1) in r8d.
readPacketFlags PROC
    movzx ecx, flags
    mov eax, ecx
    and eax, MASK version
    shr eax, version
    mov edx, ecx
    and edx, MASK priority
    shr edx, priority
    mov r8d, ecx
    and r8d, MASK active
    mov r9d, SIZEOF PacketFlags ; 1 byte
    ret
readPacketFlags ENDP
END
