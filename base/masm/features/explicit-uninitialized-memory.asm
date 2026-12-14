OPTION CASEMAP:NONE

.data?
scratch BYTE 4 DUP (?)          ; uninitialized 4-byte BSS buffer

.code
; Populates every slot [1, 2, 3, 4] before summing to 10.
sumScratchBuffer PROC
    lea rcx, scratch
    mov byte ptr [rcx + 0], 1
    mov byte ptr [rcx + 1], 2
    mov byte ptr [rcx + 2], 3
    mov byte ptr [rcx + 3], 4
    movzx eax, byte ptr [rcx + 0]
    movzx edx, byte ptr [rcx + 1]
    add eax, edx
    movzx edx, byte ptr [rcx + 2]
    add eax, edx
    movzx edx, byte ptr [rcx + 3]
    add eax, edx
    ret                         ; returns 10
sumScratchBuffer ENDP
END
