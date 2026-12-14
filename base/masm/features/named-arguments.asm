OPTION CASEMAP:NONE

.const
host_example BYTE "example.com", 0

; Binds reordered key=value macro arguments by parameter name.
CALL_CONNECT MACRO args:VARARG
    FOR item, <args>
        _pos INSTR <item>, <=>
        _key SUBSTR <item>, 1, _pos - 1
        _val SUBSTR <item>, _pos + 1
        % IFIDNI <_key>, <host>
            _host TEXTEQU _val
        % ELSEIFIDNI <_key>, <port>
            _port TEXTEQU _val
        % ELSEIFIDNI <_key>, <tls>
            _tls TEXTEQU _val
        ENDIF
    ENDM
    lea rcx, _host
    mov edx, _port
    mov r8d, _tls
    call connect
ENDM

.code
connect PROC
    mov eax, edx
    shl eax, 1
    or eax, r8d
    ret
connect ENDP

demoConnect PROC
    sub rsp, 40
    CALL_CONNECT tls=1, port=443, host=host_example
    add rsp, 40
    ret
demoConnect ENDP
END
