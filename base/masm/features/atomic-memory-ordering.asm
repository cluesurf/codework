OPTION CASEMAP:NONE

.data
payload DWORD 0
ready   DWORD 0

.code
; Producer writes payload then publishes ready with full-barrier XCHG (Release).
produceValue PROC
    mov payload, 42
    mov eax, 1
    xchg ready, eax
    ret
produceValue ENDP

; Consumer spins until ready is 1 (x86-64 Acquire load) then reads payload (42).
consumeValue PROC
spin_wait:
    mov eax, ready
    test eax, eax
    jnz got_ready
    pause
    jmp spin_wait
got_ready:
    mov eax, payload
    ret
consumeValue ENDP
END
