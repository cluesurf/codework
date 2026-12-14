OPTION CASEMAP:NONE
OPTION NOKEYWORD:<title>

Book STRUCT
    title QWORD ?
    pages DWORD ?
Book ENDS

.const
sicp_title BYTE "SICP", 0

.data
sicp Book <OFFSET sicp_title, 657>

.code
; Returns title pointer ("SICP") in rax and page count (657) in edx.
inspectBook PROC
    mov rax, sicp.title
    mov edx, sicp.pages
    ret
inspectBook ENDP
END
