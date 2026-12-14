OPTION CASEMAP:NONE

_boot_header SEGMENT READ ALIAS(".boot_header")
PUBLIC BOOT_MAGIC
BOOT_MAGIC DWORD 0CAFEBABEh
_boot_header ENDS

.code
readBootMagic PROC
    mov eax, BOOT_MAGIC         ; reads 0CAFEBABEh from .boot_header
    ret
readBootMagic ENDP
END
