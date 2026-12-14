;redcode-94
;name Ready
        ORG     main
ready   DAT     #0,     #1
main    MOV.B   ready,  out
        DAT     #0,     #0      ; halt with status 0
out     DAT     #0,     #0
        END
