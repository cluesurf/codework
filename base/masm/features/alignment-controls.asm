OPTION CASEMAP:NONE

CACHE_LINE_ALIGN EQU 64

CacheLineCounter STRUCT 64
    count QWORD 0
CacheLineCounter ENDS

.data
ALIGN 64
counter CacheLineCounter <0>

.code
; Returns (addressOf(counter) mod 64) in eax (0) and alignment (64) in edx.
checkAlignment PROC
    lea rax, counter
    and eax, CACHE_LINE_ALIGN - 1
    mov edx, CACHE_LINE_ALIGN
    ret
checkAlignment ENDP
END
