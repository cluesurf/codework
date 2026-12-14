OPTION CASEMAP:NONE

NetworkHeader STRUCT
    port WORD ?                 ; stored explicitly in big-endian byte order
NetworkHeader ENDS

.data
hdr NetworkHeader <0>

.code
; Writes 8080 (1F90h) as big-endian bytes [1Fh, 90h], then loads 8080 back.
demoBigEndianPort PROC
    mov ax, 8080
    xchg al, ah                 ; swap host little-endian to network big-endian
    mov hdr.port, ax            ; memory bytes are now [1Fh, 90h]
    lea rcx, hdr
    movzx edx, byte ptr [rcx]   ; byte0 = 1Fh
    movzx r8d, byte ptr [rcx+1] ; byte1 = 90h
    mov ax, hdr.port
    xchg al, ah                 ; convert big-endian back to host 8080
    movzx eax, ax
    ret
demoBigEndianPort ENDP
END
