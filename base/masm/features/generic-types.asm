; Workaround: MASM macros instantiate type-specialized procedures per element type.
OPTION CASEMAP:NONE

DEFINE_FIRST_OR_DEFAULT MACRO suffix, elem_type, load_reg, fallback_reg
firstOrDefault_&suffix PROC
    test edx, edx
    jz use_fallback_&suffix
    mov load_reg, elem_type PTR [rcx]
    ret
use_fallback_&suffix:
    mov load_reg, fallback_reg
    ret
firstOrDefault_&suffix ENDP
ENDM

.code
DEFINE_FIRST_OR_DEFAULT int32,  DWORD, eax, r8d
DEFINE_FIRST_OR_DEFAULT strptr, QWORD, rax, r8
END
