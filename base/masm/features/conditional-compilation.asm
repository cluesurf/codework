OPTION CASEMAP:NONE

.const
IFDEF _WIN64
    path_sep BYTE "\", 0
ELSE
    path_sep BYTE "/", 0
ENDIF

.code
platform_sep PROC
    lea rax, path_sep
    ret
platform_sep ENDP
END
