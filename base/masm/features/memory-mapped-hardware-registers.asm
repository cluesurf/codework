OPTION CASEMAP:NONE

UART_CTRL_ADDR EQU 40001000h
UartControl RECORD reserved:24, baudDivider:7, enable:1

.code
; Encodes enable=1 and baudDivider=12 into volatile MMIO register (19h).
configureUart PROC
    mov rcx, UART_CTRL_ADDR
    mov eax, (12 SHL baudDivider) OR (1 SHL enable)
    mov dword ptr [rcx], eax    ; write 00000019h to 40001000h
    mov eax, dword ptr [rcx]    ; volatile readback -> 00000019h
    ret
configureUart ENDP
END
