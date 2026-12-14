OPTION CASEMAP:NONE

Header STRUCT 4
    tag BYTE ?
    id  DWORD ?
Header ENDS

PackedHeader STRUCT 1
    tag BYTE ?
    id  DWORD ?
PackedHeader ENDS

.code
; Returns SIZEOF Header (8) in eax and SIZEOF PackedHeader (5) in edx.
compareRecordSizes PROC
    mov eax, SIZEOF Header
    mov edx, SIZEOF PackedHeader
    ret
compareRecordSizes ENDP
END
