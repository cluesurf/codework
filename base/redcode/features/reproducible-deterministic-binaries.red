;redcode-94
;name DeterministicHello
; Deterministic ICWS-94 load file with identical output across runs
        ORG     start
hello   DAT     #1,     #42
start   MOV.I   hello,  target
        DAT     #0,     #0
target  DAT     #0,     #0
        END
