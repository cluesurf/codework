OPTION CASEMAP:NONE

codeData SEGMENT READ WRITE
code_slot BYTE 11h              ; offset 0 of codeData segment
codeData ENDS

scratchData SEGMENT READ WRITE
scratch_slot BYTE 22h           ; offset 0 of scratchData segment
scratchData ENDS

.code
; Loads independent offset-0 bytes from each named segment (11h and 22h).
readDistinctSegments PROC
    movzx eax, byte ptr [code_slot]
    movzx edx, byte ptr [scratch_slot]
    ret
readDistinctSegments ENDP
END
