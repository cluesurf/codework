OPTION CASEMAP:ALL

.data
TotalCount DWORD 0

.code
runCounter PROC
    inc totalcount
    inc totalcount
    mov eax, TOTALCOUNT
    ret
runCounter ENDP
END
