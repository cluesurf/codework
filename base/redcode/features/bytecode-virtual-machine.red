;redcode-94
;name HelloAda
; Assembled into portable MARS VM bytecode instructions
        ORG     start
msg     DAT     #72,    #65
start   MOV.I   msg,    out
        DAT     #0,     #0
out     DAT     #0,     #0
        END
