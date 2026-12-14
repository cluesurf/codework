;redcode-94
MAX_RETRIES EQU 3
        ORG     totalAttempts
extra   DAT     #0,     #2
total   DAT     #0,     #0
totalAttempts
        MOV.B   #MAX_RETRIES, total
        ADD.B   extra,  total   ; 3 + 2 = 5
        DAT     #0,     #0
        END
