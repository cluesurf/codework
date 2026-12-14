OPTION CASEMAP:NONE

.const
msg_ok   BYTE "ok+cleaned", 0
msg_err1 BYTE "err1+cleaned", 0
msg_err2 BYTE "err2+cleaned", 0

.data
cleanup_runs DWORD 0

.code
; process(ecx = ok1, edx = ok2) jumps directly to shared cleanup on error.
process PROC
    test ecx, ecx
    jz fail_step1
    test edx, edx
    jz fail_step2
    lea rax, msg_ok
    jmp cleanup
fail_step1:
    lea rax, msg_err1
    jmp cleanup
fail_step2:
    lea rax, msg_err2
cleanup:
    inc cleanup_runs
    ret
process ENDP
END
