;redcode-94
        ORG     recordSign
n       DAT     #0,     #7
log     DAT     #0,     #0
recordSign
        JMZ.B   isZero, n
        SLT.B   #4000,  n       ; values >= 4000 represent negative mod 8000
        JMP     isPos
isNeg   MOV.B   #-1,    log
        JMP     done
isZero  MOV.B   #0,     log
        JMP     done
isPos   MOV.B   #1,     log
done    DAT     #0,     #0
        END
