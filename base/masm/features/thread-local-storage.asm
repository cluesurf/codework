OPTION CASEMAP:NONE

EXTERN _tls_index:DWORD

_tls SEGMENT READ WRITE
thread_counter DWORD 0
_tls ENDS

.code
; Adds ecx to the calling thread's private counter and returns the new value.
incrementThreadCounter PROC
    mov eax, _tls_index
    mov rdx, qword ptr gs:[58h] ; TEB.ThreadLocalStoragePointer
    mov rdx, [rdx + rax * 8]    ; current thread TLS block
    mov r8d, SECTIONREL thread_counter
    add dword ptr [rdx + r8], ecx
    mov eax, dword ptr [rdx + r8]
    ret
incrementThreadCounter ENDP
END
